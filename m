From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make platform extraConfig injection opt-out
Date: Wed, 11 Mar 2026 11:25:51 +0000
Message-ID: <413059.c4038547629@nixpkgs.nixlore.dev>
In-Reply-To: <413059@nixpkgs.nixlore.dev>
References: <413059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413059#issuecomment-4038547629
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate, a functional  equivalent using `enableCommonConfig ? true` was introduced independently of my effort in the meantime.
