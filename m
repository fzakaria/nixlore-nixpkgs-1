From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Wed, 25 Dec 2024 21:02:43 +0000
Message-ID: <368124.c2561999304@nixpkgs.nixlore.dev>
In-Reply-To: <368124@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#issuecomment-2561999304
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just let them run then check the ones that are failing

Em qua., 25 de dez. de 2024 16:24, Lewis ***@***.***>
escreveu:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/tools/admin/upcloud-cli/default.nix
> <https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1897456166>:
>
> > +}:
> +
> +buildGoModule rec {
> +  pname = "upcloud-cli";
> +  version = "3.13.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "UpCloudLtd";
> +    repo = "upcloud-cli";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-0hXqqLqZLX9zkRk6/sOh3/w+v5piuAV1277Nk6w1i6s=";
> +  };
> +
> +  vendorHash = "sha256-Sl9D8PyqWfTBrPsVxJtLmU3Qxe5f3kpwd5Oi+5YZ4oo=";
> +
> +  doCheck = false;
>
> Should I exhaustively try to find tests that attempt to reach the
> internet, or is it fine that I was able to run all the tests successfully
> with no connection?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1897456166>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ADXXO6BJEGCMWHEHWVHFQWT2HMA57AVCNFSM6AAAAABUGAEOJCVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDKMRSGY2TENJQG4>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
