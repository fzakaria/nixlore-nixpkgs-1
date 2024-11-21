From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret: extra features
Date: Thu, 21 Nov 2024 01:02:25 +0000
Message-ID: <356339.c2489852365@nixpkgs.nixlore.dev>
In-Reply-To: <356339@nixpkgs.nixlore.dev>
References: <356339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356339#issuecomment-2489852365
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roman3pm It's ready for testing. Actually super easy. All you need to do is add this to your nixos config:
```text
disabledModules = [ "services/networking/zapret.nix" ];
```
Then copy-paste https://github.com/NixOS/nixpkgs/blob/2cde9592dfba6ea3a95d6cece22a328927908864/nixos/modules/services/networking/zapret.nix and import it as a regular module. Switch and test.
