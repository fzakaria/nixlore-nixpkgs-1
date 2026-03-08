From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicost: init at 1.1.18
Date: Sun, 08 Mar 2026 14:47:22 +0000
Message-ID: <301782.rc2901929744@nixpkgs.nixlore.dev>
In-Reply-To: <301782.patch.23795f450159@nixpkgs.nixlore.dev>
References: <301782@nixpkgs.nixlore.dev> <301782.patch.23795f450159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301782#discussion_r2901929744
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicost/package.nix b/pkgs/by-name/ki/kicost/package.nix

`python3.pkgs.buildPythonApplication` needs to replaced with `buildPythonApplication`
