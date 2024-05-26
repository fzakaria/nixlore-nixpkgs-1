From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpac: 2.2.1 -> 2.4.0, clear knownVulnerabilities list
Date: Sun, 26 May 2024 00:34:51 +0000
Message-ID: <305402.rc1614973981@nixpkgs.nixlore.dev>
In-Reply-To: <305402.patch.85b246b6d48e@nixpkgs.nixlore.dev>
References: <305402@nixpkgs.nixlore.dev> <305402.patch.85b246b6d48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305402#discussion_r1614973981
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpac/default.nix b/pkgs/applications/video/gpac/default.nix
> @@ -61,60 +38,9 @@ stdenv.mkDerivation rec {
> [...]
> -      "CVE-2023-1448"
> -      "CVE-2023-0866"
>        "CVE-2023-0841"
> -      "CVE-2023-0819"
> -      "CVE-2023-0818"
> -      "CVE-2023-0817"
> +      "CVE-2024-24265"
> +      "CVE-2024-24266"

~~Maybe readd [CVE-2024-24267](https://nvd.nist.gov/vuln/detail/CVE-2024-24267)?~~
