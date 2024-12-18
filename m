From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opnieuw: init at 3.0.0
Date: Wed, 18 Dec 2024 18:26:29 +0000
Message-ID: <303324.rc1890666655@nixpkgs.nixlore.dev>
In-Reply-To: <303324.patch.b570c4dfde69@nixpkgs.nixlore.dev>
References: <303324@nixpkgs.nixlore.dev> <303324.patch.b570c4dfde69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303324#discussion_r1890666655
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opnieuw/default.nix b/pkgs/development/python-modules/opnieuw/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "sha256-BxhSz+AsL7lU3zw9tIL2R+Pxktb8NG2/UKPtEDJT+Qo=";
> +  };
> +
> +  propagatedBuildInputs = [ typing-extensions ];
> +
> +  meta = with lib; {
> +    description = "Python retrying library: One weird trick to make your code more reliable";
> +    homepage = "https://github.com/channable/opnieuw";

```suggestion
    homepage = "https://github.com/channable/opnieuw";
    changelog = "https://github.com/channable/opnieuw/blob/master/CHANGELOG.md";
```
Or link to the latest version if you prefer.
