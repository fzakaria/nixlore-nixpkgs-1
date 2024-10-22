From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Tue, 22 Oct 2024 11:25:38 +0000
Message-ID: <323382.rc1810541700@nixpkgs.nixlore.dev>
In-Reply-To: <323382.r2384900769@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.r2384900769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1810541700
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -1,39 +1,48 @@
> [...]
>  
> -  propagatedBuildInputs = with python3Packages ; [
> +  nativeBuildInputs = with python3Packages; [ pip ];
> +
> +  propagatedBuildInputs = (with python3Packages; [
> +    packaging
>      pillow
>      pyqt5

```suggestion
```
