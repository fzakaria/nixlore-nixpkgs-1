From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Wed, 10 Jul 2024 14:52:58 +0000
Message-ID: <326102.rc1672444961@nixpkgs.nixlore.dev>
In-Reply-To: <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1672444961
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      terminal = false;
> +      mimeTypes = [ "application/filius-project" ];
> +      categories = [ "Education" ];
> +      startupNotify = false;
> +      extraConfig = {
> +        "GenericName[en]" = "Computer Network simulator";
> +        "GenericName[de]" = "Computer-Netzwerksimulator";
> +        "Comment[en]" = "A Computer Network Simulator for Secondary Schools";

```suggestion
      genericName = "Computer network simulator";
      comment = "A Computer network simulator for secondary schools";
      icon = "filius";
      exec = "filius";
      terminal = false;
      mimeTypes = [ "application/filius-project" ];
      categories = [ "Education" ];
      startupNotify = false;
      extraConfig = {
        "GenericName[en]" = "Computer network simulator";
        "GenericName[de]" = "Computer-Netzwerksimulator";
        "Comment[en]" = "A computer network simulator for secondary schools";
```
Why is computer network simulator capitalized here? It's not the start of a sentence and not it's a name. Same thing with secondary schools.
