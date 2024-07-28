From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wavebox: 10.124.17-2 -> 10.127.10-2
Date: Sun, 28 Jul 2024 18:19:16 +0000
Message-ID: <324822.c2254602034@nixpkgs.nixlore.dev>
In-Reply-To: <324822@nixpkgs.nixlore.dev>
References: <324822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324822#issuecomment-2254602034
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error when running nixpkgs-review.
```
error:
       … while calling the 'listToAttrs' builtin

         at /nix/store/fg7dh6aandk5iy5hmfr5n6n8nqggsr93-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:1:

           45|
           46| listToAttrs (concatMap getProperties attrs)
             | ^
           47|

       … while calling the 'concatMap' builtin

         at /nix/store/fg7dh6aandk5iy5hmfr5n6n8nqggsr93-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:14:

           45|
           46| listToAttrs (concatMap getProperties attrs)
             |              ^
           47|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "addOpenGLRunpath" at /home/masum/.cache/nixpkgs-review/pr-324822-1/nixpkgs/pkgs/applications/networking/instant-messengers/wavebox/default.nix:34'
```
