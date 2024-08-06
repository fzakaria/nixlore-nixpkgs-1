From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Tue, 06 Aug 2024 01:03:01 +0000
Message-ID: <326102.rc1704771910@nixpkgs.nixlore.dev>
In-Reply-To: <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1704771910
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      type = "Application";
> +      name = "Filius";
> +      desktopName = "Filius";
> +      genericName = "Computer network simulator";
> +      comment = "A Computer network simulator for secondary schools";

```suggestion
      comment = "A computer network simulator for secondary schools";
```
