From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dclock: init at 0.1.0
Date: Wed, 04 Dec 2024 00:47:10 +0000
Message-ID: <361576.c2515890669@nixpkgs.nixlore.dev>
In-Reply-To: <361576@nixpkgs.nixlore.dev>
References: <361576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361576#issuecomment-2515890669
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you make a new change, it is best to squash the commit into the init one, it makes things a bit easier, also all commits follow the same pattern of `package_name: fix invalid path`.

Also when packaging applications the file used in most cases is `package.nix` rather than `default.nix`, I believe that's why the nixpkgs vetting check fails. This is the recommendation
```
Please define it in pkgs/by-name/dc/dclock/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
```
