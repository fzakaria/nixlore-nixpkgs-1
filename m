From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: uniqify files by inode number before stripping
Date: Fri, 24 May 2024 06:41:56 +0000
Message-ID: <314175.c2128694495@nixpkgs.nixlore.dev>
In-Reply-To: <314175@nixpkgs.nixlore.dev>
References: <314175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314175#issuecomment-2128694495
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just move the symlinkification to before the stripping, like @puckipedia [suggested](https://github.com/tpwrules/nixos-apple-silicon/issues/199#issuecomment-2111036503)?
