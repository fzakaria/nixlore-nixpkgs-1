From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ao3downloader: init at 2025.6.1
Date: Wed, 25 Jun 2025 05:19:36 +0000
Message-ID: <419739.rc2165801029@nixpkgs.nixlore.dev>
In-Reply-To: <419739.patch.a08205f17335@nixpkgs.nixlore.dev>
References: <419739@nixpkgs.nixlore.dev> <419739.patch.a08205f17335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419739#discussion_r2165801029
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/ao3downloader/package.nix b/pkgs/by-name/ao/ao3downloader/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +python312Packages.buildPythonApplication rec {
> +  pname = "ao3downloader";
> +  version = "2025.6.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "nianeyna";
> +    repo = pname;

```suggestion
    repo = "ao3downloader";
```
Do not rely on repo names matching program names
