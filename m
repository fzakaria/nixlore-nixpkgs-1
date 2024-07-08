From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Mon, 08 Jul 2024 15:22:43 +0000
Message-ID: <325562.rc1668845159@nixpkgs.nixlore.dev>
In-Reply-To: <325562.patch.f27707080129@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev> <325562.patch.f27707080129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#discussion_r1668845159
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -1,39 +1,158 @@
> [...]
> -  meta = with lib; {
> +
> +  src = fetchFromGitHub {
> +    owner = "PCSX2";
> +    repo = "pcsx2";
> +    fetchSubmodules = true;
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-WiwnP5yoBy8bRLUPuCZ7z4nhIzrY8P29KS5ZjErM/A4=";

```suggestion
    hash = "sha256-WiwnP5yoBy8bRLUPuCZ7z4nhIzrY8P29KS5ZjErM/A4=";
```
