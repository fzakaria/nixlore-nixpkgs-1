From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splice.nix: Handle maybe throw sets
Date: Mon, 02 Dec 2024 20:40:04 +0000
Message-ID: <360602.r2473863913@nixpkgs.nixlore.dev>
In-Reply-To: <360602@nixpkgs.nixlore.dev>
References: <360602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360602#pullrequestreview-2473863913
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Maybe extract the use of `lib` to the topmost place that it could occur?

```
lib:

let
  inherit (lib) ...;
in

pkgs: actuallySplice:
```

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
