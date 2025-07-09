From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] procfd: init at 1.1.0
Date: Wed, 09 Jul 2025 17:34:33 +0000
Message-ID: <423769.rc2195606038@nixpkgs.nixlore.dev>
In-Reply-To: <423769.patch.2d3594f389f9@nixpkgs.nixlore.dev>
References: <423769@nixpkgs.nixlore.dev> <423769.patch.2d3594f389f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423769#discussion_r2195606038
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/procfd/package.nix b/pkgs/by-name/pr/procfd/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "deshaw";
> +    repo = "procfd";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-HqetvI6IeL/3lDkaRyav71kKmkTXo0STCjdVIziWGkQ=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion

```
Was needed for 24.11 backports, which is already at EOL
