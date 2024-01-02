From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sharp-aquos-rc: init at 0.4
Date: Tue, 02 Jan 2024 20:10:50 +0000
Message-ID: <278178.rc1439782096@nixpkgs.nixlore.dev>
In-Reply-To: <278178.patch.bde0a4ee577e@nixpkgs.nixlore.dev>
References: <278178@nixpkgs.nixlore.dev> <278178.patch.bde0a4ee577e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278178#discussion_r1439782096
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sharp-aquos-rc/default.nix b/pkgs/development/python-modules/sharp-aquos-rc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "sharp-aquos-rc";
> +  version = "0.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jmoore987";
> +    repo = pname;

That's why we rarely tie repo to pname.

```
trying https://github.com/jmoore987/sharp-aquos-rc/archive/refs/tags/0.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     9    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
