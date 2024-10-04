From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 03:34:01 +0000
Message-ID: <336261.rc1787076813@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1787069261@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1787069261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1787076813
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -15,6 +15,8 @@
>  /.github/workflows @NixOS/Security @Mic92 @zowoq
>  /.github/workflows/check-nix-format.yml @infinisil
>  /.github/workflows/nixpkgs-vet.yml @infinisil @philiptaron
> +/.github/workflows/codeowners.yml @infinisil
> +/.github/OWNERS @infinisil
>  /ci @infinisil @philiptaron @NixOS/Security

Also, for what it's worth, validate codeowners could probably be contorted slightly to support failing on certain files we specify, and then have a CI step that could be required with a GitHub branch rule to block merge, but that would then need to be overridden either by someone with correct permissions or some more complicated mechanism.

(but that's not something to do for this PR ofc!)
