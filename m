From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] gitlab: 16.5.4 -> 16.7.0
Date: Fri, 12 Jan 2024 15:21:38 +0000
Message-ID: <280290.c1889499604@nixpkgs.nixlore.dev>
In-Reply-To: <280290@nixpkgs.nixlore.dev>
References: <280290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280290#issuecomment-1889499604
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this now breaks the container registry:
```
error: hash mismatch in fixed-output derivation '/nix/store/y59s3i2sncxd8ix253v6fwfhbk3iwnaf-source.drv':
         specified: sha256-vQ5bP2S1McZxD+Mjw0y/+GB8ntv8nQynM1cIWtUK7pU=
            got:    sha256-egslb+8+RsDjpL5xQpdCU3QwFH59grRCkODQnAkZe/0=
```
