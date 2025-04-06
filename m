From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Sun, 06 Apr 2025 12:08:07 +0000
Message-ID: <396518.rc2030132905@nixpkgs.nixlore.dev>
In-Reply-To: <396518.patch.6655ee4f8a2b@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev> <396518.patch.6655ee4f8a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#discussion_r2030132905
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "mslicer";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "connorslade";
> +    repo = pname;

```suggestion
    repo = "mslicer";
```

See https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-1876291525.
