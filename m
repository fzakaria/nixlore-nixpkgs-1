From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pcsc-safenet: 10.8.28 -> 10.8.1050
Date: Wed, 02 Oct 2024 14:33:26 +0000
Message-ID: <341808.rc1784645717@nixpkgs.nixlore.dev>
In-Reply-To: <341808.rc1784619942@nixpkgs.nixlore.dev>
References: <341808@nixpkgs.nixlore.dev> <341808.rc1784619942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341808#discussion_r1784645717
X-GitHub-Login: tmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsc-safenet/default.nix b/pkgs/tools/security/pcsc-safenet/default.nix
> @@ -4,23 +4,21 @@
> [...]
> -    in fetchzip {
> -      url = "https://www.digicert.com/StaticFiles/SAC_${versionWithUnderscores}_GA_Build.zip";
> -      hash = "sha256-7XWj3T9/KnmgQ05urOJV6dqgkAS/A2G7efnqjQO2ing=";
> +  src = fetchzip {
> +      # Version name in archive different from deb file inside
> +      url = "https://www.digicert.com/StaticFiles/Linux_SAC_10_8_R1_GA.zip";
> +      hash = "sha256-Wh2Ax4ZVFKqn0yDwZmwvtUqwQNYyBng08IPfemHzZC0=";
>      };

Ah, yes, also the previous two lines had extra indent, fixed now...
