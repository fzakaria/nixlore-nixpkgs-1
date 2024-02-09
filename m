From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing (oreo-cursors-plus) package that shows on nixpkgs search.
Date: Fri, 09 Feb 2024 21:23:37 +0000
Message-ID: <287388.c1936622163@nixpkgs.nixlore.dev>
In-Reply-To: <287388@nixpkgs.nixlore.dev>
References: <287388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287388#issuecomment-1936622163
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the man page
```
•  --installed
   The query operates on the store paths that are installed in the current generation of the active profile. This is the default.
```
This is the correct command:
```
$ nix-env --query --available oreo-cursors-plus
error: selector 'oreo-cursors-plus' matches no derivations, maybe you meant:
       oreo-cursors-plus-unstable
```
