From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pgadmin4: fix build. Also fix flask-security-too
Date: Sat, 28 Oct 2023 12:02:40 +0000
Message-ID: <262702.rc1375242174@nixpkgs.nixlore.dev>
In-Reply-To: <262702.patch.b553f3a109ea@nixpkgs.nixlore.dev>
References: <262702@nixpkgs.nixlore.dev> <262702.patch.b553f3a109ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262702#discussion_r1375242174
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
> @@ -92,12 +94,12 @@ buildPythonPackage rec {
>      mfa = [
>        cryptography
>        phonenumbers
> +      webauthn

qrcode was moved from common to mfa.

https://github.com/Flask-Middleware/flask-security/blob/5.3.0/pyproject.toml#L57
