From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 03:16:17 +0000
Message-ID: <336261.rc1787069261@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.93dcd42f2b20@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.93dcd42f2b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1787069261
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

> This PR still runs the native CODEOWNERS together with the alternative mechanism, so that we can run it for some time to confirm that it works correctly. Once confirmed, we'll be able to easily turn off the native CODEOWNERS and just rely on the alternate mechanism.

I think it may still be worthwhile to keep the native codeowners file around for specific parts of the codebase, that way we can limit who can merge using branch rules on parts that could be considered critical.

Of course that kind usage should probably be limited, and wouldn't help with avoiding pings for those parts.
