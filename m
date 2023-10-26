From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets-stable: disable a failing test.
Date: Thu, 26 Oct 2023 21:13:02 +0000
Message-ID: <263650.c1781901885@nixpkgs.nixlore.dev>
In-Reply-To: <263650@nixpkgs.nixlore.dev>
References: <263650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263650#issuecomment-1781901885
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 
this fails to eval for me ( just the bottom of the logs ) running nixpkgs-review
```
        at /home/kirillvr/.cache/nixpkgs-review/pr-263650/nixpkgs/lib/customisation.nix:80:6:

           79|   makeOverridable = f: lib.setFunctionArgs
           80|     (origArgs: let
             |      ^
           81|       result = f origArgs;

       error: function 'anonymous lambda' called with unexpected argument 'disabledTests'

       at /home/kirillvr/.cache/nixpkgs-review/pr-263650/nixpkgs/pkgs/tools/audio/beets/common.nix:1:1:

```
