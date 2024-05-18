From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bend
Date: Sat, 18 May 2024 08:33:07 +0000
Message-ID: <312527.c2118698090@nixpkgs.nixlore.dev>
In-Reply-To: <312527@nixpkgs.nixlore.dev>
References: <312527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312527#issuecomment-2118698090
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ty :) ok this compiles but i have a different error now:

```
Errors:
Error reading result from hvm. Output :
Expected `Term`:
  2 | HVM_MAIN_CALL = .out.hvm
exit status: 1
```

using the [all_tree.bend](https://github.com/HigherOrderCO/Bend/blob/main/examples/all_tree.bend) example running `bend run all_tree.bend`.

i was thinking i might have to wait till it gets a bit more stable but ive seen [fireship do it](https://www.youtube.com/watch?v=HCOQmKTFzYY) so i tried making a nix package as soon as possible :).
