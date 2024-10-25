From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Initial Magewell MWEcoCapture driver support
Date: Fri, 25 Oct 2024 11:12:35 +0000
Message-ID: <282675.rc1816494923@nixpkgs.nixlore.dev>
In-Reply-To: <282675.patch.b15aa0800b04@nixpkgs.nixlore.dev>
References: <282675@nixpkgs.nixlore.dev> <282675.patch.b15aa0800b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282675#discussion_r1816494923
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mwecocapture/default.nix b/pkgs/os-specific/linux/mwecocapture/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.magewell.com/";
> +    description = "Linux driver for the Magewell Eco Capture family";
> +    license = licenses.unfreeRedistributable;
> +    maintainers = with maintainers; [ hmelder ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    mainProgram = "mweco-info";
```
