From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qttools
Date: Fri, 21 Feb 2025 14:44:58 +0000
Message-ID: <383932.c2674740273@nixpkgs.nixlore.dev>
In-Reply-To: <383932@nixpkgs.nixlore.dev>
References: <383932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383932#issuecomment-2674740273
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to reproduce the issue with the suggested command:
```
nix-build '<nixpkgs>' -A qt6.qttools && nix-build '<nixpkgs>' -A qt6.qttools --check --keep-failed
```
