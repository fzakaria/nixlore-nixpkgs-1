From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: migrate to the new meson build system
Date: Wed, 16 Apr 2025 15:40:32 +0000
Message-ID: <399190.c2809984141@nixpkgs.nixlore.dev>
In-Reply-To: <399190@nixpkgs.nixlore.dev>
References: <399190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399190#issuecomment-2809984141
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why you can't `postPatch = "rm Makefile"`?
