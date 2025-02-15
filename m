From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] longcat: init at 0.0.12
Date: Sat, 15 Feb 2025 06:42:18 +0000
Message-ID: <380813.rc1957054134@nixpkgs.nixlore.dev>
In-Reply-To: <380813.patch.6b6f42746b5c@nixpkgs.nixlore.dev>
References: <380813@nixpkgs.nixlore.dev> <380813.patch.6b6f42746b5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380813#discussion_r1957054134
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/longcat/package.nix b/pkgs/by-name/lo/longcat/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildGoModule rec {
> +  pname = "longcat";
> +  version = "0.0.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "mattn";
> +    repo = "longcat";
> +    rev = "8705c28e43fc1d225b8cf7aa057b7902fd9f81e1";

```suggestion
    tag = "v${version}";
```
