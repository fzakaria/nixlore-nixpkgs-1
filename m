From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypoint: remove
Date: Wed, 24 Apr 2024 14:39:47 +0000
Message-ID: <306539.r2020076977@nixpkgs.nixlore.dev>
In-Reply-To: <306539@nixpkgs.nixlore.dev>
References: <306539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306539#pullrequestreview-2020076977
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Per step 6 of https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#deprecatingremoving-packages :

```sh
$ nix-env -qaP -f . --show-trace
[ ... list of programs ...]
```

Reviewed-by: tomfitzhenry <tomfitzhenry@users.noreply.github.com>
