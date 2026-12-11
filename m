From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette-exporter: init at 0.23.0
Date: Fri, 11 Dec 2026 23:37:31 +0000
Message-ID: <558051.rc4895342411@nixpkgs.nixlore.dev>
In-Reply-To: <558051.patch.e4570650140b@nixpkgs.nixlore.dev>
References: <558051@nixpkgs.nixlore.dev> <558051.patch.e4570650140b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558051#discussion_r4895342411
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette-exporter/default.nix b/pkgs/development/python-modules/starlette-exporter/default.nix

```suggestion
  pythonImportsCheck = [ "starlette_exporter" ];
```
