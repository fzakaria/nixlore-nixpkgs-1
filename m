From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rt: 5.0.3 -> 5.0.5
Date: Fri, 20 Oct 2023 14:46:35 +0000
Message-ID: <262283.r1690210499@nixpkgs.nixlore.dev>
In-Reply-To: <262283@nixpkgs.nixlore.dev>
References: <262283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262283#pullrequestreview-1690210499
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review gives me this:

```
[..]
       error: attribute 'getOut' missing

       at /home/sgo/.cache/nixpkgs-review/pr-262283-1/nixpkgs/pkgs/top-level/perl-packages.nix:10753:26:

        10752|     HOME = "/build";
        10753|     FONTCONFIG_PATH = "${lib.getOut pkgs.fontconfig}/etc/fonts";
             |                          ^
        10754|

```
