From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Mon, 19 Jan 2026 19:57:07 +0000
Message-ID: <424406.rc2705939058@nixpkgs.nixlore.dev>
In-Reply-To: <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r2705939058
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix

```suggestion
  inherit (foks) src version;
```
