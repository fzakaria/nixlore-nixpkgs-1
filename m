From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: python-jwt (some confusing/incorrect package naming in nixpkgs)
Date: Tue, 31 Oct 2023 11:52:16 +0000
Message-ID: <264572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264572
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PLEASE NOTE: The package in nixpkgs called [python-jwt](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/development/python-modules/python-jwt/default.nix) is not actually the [python-jwt module on pypi](https://pypi.org/project/python-jwt/). The aforementioned package is called [jwt on pypi](https://pypi.org/project/jwt/). To confuse things even further, there is also a [pyjwt on pypi](https://pypi.org/project/PyJWT/).

**Project description**

Module for generating and verifying [JSON Web Tokens](http://self-issued.info/docs/draft-ietf-oauth-json-web-token.html).

**Metadata**

* homepage URL: https://pypi.org/project/python-jwt/ 
* source URL: https://github.com/davedoesdev/python-jwt
* license: mit
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264572
