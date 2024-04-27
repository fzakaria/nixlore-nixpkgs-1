From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumafly: init at 3.2.0.0
Date: Sat, 27 Apr 2024 08:18:39 +0000
Message-ID: <306907.rc1581757001@nixpkgs.nixlore.dev>
In-Reply-To: <306907.patch.bf22d293fad5@nixpkgs.nixlore.dev>
References: <306907@nixpkgs.nixlore.dev> <306907.patch.bf22d293fad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306907#discussion_r1581757001
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pname = "lumafly";
> +  version = "3.2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "TheMulhima";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-oDSM5Ev9SCjbvCgDZcpzm2bVnzG04yy/WaSwJyh0b18=";

```suggestion
    hash = "sha256-oDSM5Ev9SCjbvCgDZcpzm2bVnzG04yy/WaSwJyh0b18=";
```
