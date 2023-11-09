From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 10.3.3 -> 10.4
Date: Thu, 09 Nov 2023 19:45:08 +0000
Message-ID: <261924.c1804529385@nixpkgs.nixlore.dev>
In-Reply-To: <261924@nixpkgs.nixlore.dev>
References: <261924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261924#issuecomment-1804529385
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, nice catch, looks like the problem comes from the files being +x in the upstream repo. I'll make a patch upstream and apply it here.
