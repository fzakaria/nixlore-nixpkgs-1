From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Wed, 28 Aug 2024 22:45:54 +0000
Message-ID: <326102.rc1735366630@nixpkgs.nixlore.dev>
In-Reply-To: <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1735366630
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "filius";
> +
> +  # UPDATE instructions
> +  #
> +  # - Open https://www.lernsoftware-filius.de/Herunterladen and copy download link to clipboard.
> +  #   (e.g. https://www.lernsoftware-filius.de/downloads/Setup/filius-2.5.1.zip)
> +  # - identify the new version string.

```suggestion
```
We can use https://gitlab.com/filius1/filius instead so updates can be automated.
