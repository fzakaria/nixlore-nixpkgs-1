From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/television: init module
Date: Fri, 11 Apr 2025 13:23:15 +0000
Message-ID: <397872.c2796909388@nixpkgs.nixlore.dev>
In-Reply-To: <397872@nixpkgs.nixlore.dev>
References: <397872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397872#issuecomment-2796909388
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa, I've done the shell-completion in the package in my previous commit. 😊
But the point that was made to me is that the "completion" of television would (just) overwrite the default behavior for `Ctrl+T` and `Ctrl+R` (see https://github.com/alexpasmantier/television/wiki/Shell-Autocompletion).
