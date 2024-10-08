From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Tue, 08 Oct 2024 15:02:38 +0000
Message-ID: <314934.rc1792053591@nixpkgs.nixlore.dev>
In-Reply-To: <314934.patch.65c965f047b6@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev> <314934.patch.65c965f047b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#discussion_r1792053591
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    name = "pyfa-${version}";
> +    hash = "sha256-+nyIG6pweIgC6ZiWJaO4E2Fp0/zP+DhQrUWzHnIBQXk=";
> +  };
> +in
> +appimageTools.wrapType1 {
> +  inherit pname version src;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
