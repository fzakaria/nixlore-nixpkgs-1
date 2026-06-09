From: "Johan-Mi" <Johan-Mi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: prismlauncher-offline
Date: Tue, 09 Jun 2026 10:34:29 +0000
Message-ID: <377969.c4658893206@nixpkgs.nixlore.dev>
In-Reply-To: <377969@nixpkgs.nixlore.dev>
References: <377969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377969#issuecomment-4658893206
X-GitHub-Login: Johan-Mi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no reason for anyone to use Prismlauncher without the offline patch. Why not add this patch to `prismlauncher-unwrapped` so that those who use an online account can keep doing so, and those who want to play without an account can do so without having to spend any effort on getting the patched version?
