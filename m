From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Sat, 30 Aug 2025 11:12:50 +0000
Message-ID: <325793.c3239196180@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-3239196180
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther, you should be able to just put it in the parent directory though. While my use case has no acceptable workaround.

From the direnv man page:
> Before  each prompt it checks for the existence of an .envrc file in the
       current and parent directories. If the file exists, it is loaded into  a
       bash  sub-shell  and  all exported variables are then captured by direnv
       and then made available to your current shell, while unset variables are
       removed.
