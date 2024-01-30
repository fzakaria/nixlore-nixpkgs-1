From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfannots2json: init at 1.0.16
Date: Tue, 30 Jan 2024 00:27:00 +0000
Message-ID: <284847.rc1470410823@nixpkgs.nixlore.dev>
In-Reply-To: <284847.patch.634277c50bc2@nixpkgs.nixlore.dev>
References: <284847@nixpkgs.nixlore.dev> <284847.patch.634277c50bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284847#discussion_r1470410823
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfannots2json/package.nix b/pkgs/by-name/pd/pdfannots2json/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "pdfannots2json";
> +  version = "1.0.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "mgmeyers";
> +    repo = pname;
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-qk4OSws/6SevN/Q0lsyxw+fZkm2uy1WwOYYL7CB7QUk=";  # Replace with the correct sha256

```suggestion
    sha256 = "sha256-qk4OSws/6SevN/Q0lsyxw+fZkm2uy1WwOYYL7CB7QUk=";
```
