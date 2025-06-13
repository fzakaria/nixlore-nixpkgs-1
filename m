From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ci: init
Date: Fri, 13 Jun 2025 15:17:54 +0000
Message-ID: <416459.rc2145318829@nixpkgs.nixlore.dev>
In-Reply-To: <416459.rc2145259135@nixpkgs.nixlore.dev>
References: <416459@nixpkgs.nixlore.dev> <416459.rc2145259135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416459#discussion_r2145318829
X-GitHub-Login: wolfgangwalther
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

Added a commit to do that, can always drop it if objected to by other team members.
