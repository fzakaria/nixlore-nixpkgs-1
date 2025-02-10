From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.jurigged: init at 0.6.0
Date: Mon, 10 Feb 2025 04:49:11 +0000
Message-ID: <378941.c2646912605@nixpkgs.nixlore.dev>
In-Reply-To: <378941@nixpkgs.nixlore.dev>
References: <378941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378941#issuecomment-2646912605
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests can be left out if sdists are not configured to include them. That is
not a Pypi issue. Conversely github fetch may require submodules and extra
preprocessing to get artifacts and vendored sources.

On Sun, Feb 9, 2025 at 10:55 PM Ethan Carter Edwards <
***@***.***> wrote:

> ***@***.**** requested changes on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/codefind/default.nix
> <https://github.com/NixOS/nixpkgs/pull/378941#discussion_r1948365281>:
>
> > +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ouyKLAGAOZ6oON/NzDRMqJ+XuKopO8F7IrLAI6ugb7w=";
> +  };
>
> @veprbl <https://github.com/veprbl> Pypi tends to leave out package tests
> and the like.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/378941#pullrequestreview-2604643871>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAB36RLJBRMSE2XIJLW3HI32PAPLTAVCNFSM6AAAAABWKZV7UKVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDMMBUGY2DGOBXGE>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
