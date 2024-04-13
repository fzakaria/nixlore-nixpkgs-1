From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynmeagps: init at 1.0.35
Date: Sat, 13 Apr 2024 19:45:02 +0000
Message-ID: <302260.rc1564219647@nixpkgs.nixlore.dev>
In-Reply-To: <302260.patch.c8eabd7a1538@nixpkgs.nixlore.dev>
References: <302260@nixpkgs.nixlore.dev> <302260.patch.c8eabd7a1538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302260#discussion_r1564219647
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynmeagps/default.nix b/pkgs/development/python-modules/pynmeagps/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "pynmeagps"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/Knio/pynmea2";
> +    description = "Python 3 parser aimed primarily at the subset of the NMEA 0183 v4 protcol relevant to GNSS/GPS receivers";

```suggestion
    description = "NMEA protocol parser and generator";
```
https://github.com/semuconsulting/pynmeagps/blob/4fcc798b8a6033bdb6d4e61f9532bf247fccb216/pyproject.toml#L9
