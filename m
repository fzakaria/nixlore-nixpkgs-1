From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schismtracker: 20240809 -> 20241226
Date: Tue, 28 Jan 2025 09:23:31 +0000
Message-ID: <374726.rc1931802888@nixpkgs.nixlore.dev>
In-Reply-To: <374726.patch.8e7f27259cc4@nixpkgs.nixlore.dev>
References: <374726@nixpkgs.nixlore.dev> <374726.patch.8e7f27259cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374726#discussion_r1931802888
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/schismtracker/default.nix b/pkgs/applications/audio/schismtracker/default.nix
> @@ -9,17 +9,19 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "schismtracker";
> -  version = "20240809";
> +  version = "20241226";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;

```suggestion
    owner = "schismtracker";
    repo = "schismtracker";
```
