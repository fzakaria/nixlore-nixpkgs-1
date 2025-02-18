From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idmail: init at 1.0.1
Date: Tue, 18 Feb 2025 19:37:51 +0000
Message-ID: <382928.rc1960467419@nixpkgs.nixlore.dev>
In-Reply-To: <382928.patch.2484fd54d1df@nixpkgs.nixlore.dev>
References: <382928@nixpkgs.nixlore.dev> <382928.patch.2484fd54d1df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382928#discussion_r1960467419
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idmail/package.nix b/pkgs/by-name/id/idmail/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  });
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "idmail";
> +  version = "1.0.1";
> +  src = fetchFromGitHub {
> +    owner = "oddlama";
> +    repo = pname;

```suggestion
    repo = "idmail";
```
See #277994
