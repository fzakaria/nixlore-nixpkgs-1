From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ci: init
Date: Fri, 13 Jun 2025 14:46:13 +0000
Message-ID: <416459.rc2145259135@nixpkgs.nixlore.dev>
In-Reply-To: <416459.patch.ec9986a919dd@nixpkgs.nixlore.dev>
References: <416459@nixpkgs.nixlore.dev> <416459.patch.ec9986a919dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416459#discussion_r2145259135
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -15,9 +15,9 @@
> [...]
>  # CI
>  /.github/*_TEMPLATE*                    @SigmaSquadron
> -/.github/actions                        @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
> -/.github/workflows                      @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
> -/ci                                     @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
> +/.github/actions                        @NixOS/Security @NixOS/Nixpkgs-CI
> +/.github/workflows                      @NixOS/Security @NixOS/Nixpkgs-CI
> +/ci                                     @NixOS/Security @NixOS/Nixpkgs-CI

Please drop security. The number of notifications is just too much, so we need to put more trust into team members, which is fine by me.

cc @NixOS/security
