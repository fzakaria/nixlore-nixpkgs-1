From: "u2x1" <u2x1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_haskellPackages.xmonad-contrib_0.18.0_?= =?utf-8?q?=E2=86=92_0.18.1?=
Date: Fri, 20 Sep 2024 08:44:20 +0000
Message-ID: <340712.c2363191731@nixpkgs.nixlore.dev>
In-Reply-To: <340712@nixpkgs.nixlore.dev>
References: <340712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340712#issuecomment-2363191731
X-GitHub-Login: u2x1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect you'll be able to use xmonad-contrib `>= 0.18.1` by using `haskellPackages.xmonad_0_18_0`, though.


Thank you.

I am still fairly new to nix. Can you please tell me what should I do next?

```
windowManager.xmonad = {
  enable = true;
  enableContribAndExtras = true;
  extraPackages = haskellPackages : [
    haskellPackages.xmonad-contrib
    haskellPackages.xmonad-extras
    haskellPackages.xmobar
    haskellPackages.xmonad_0_18_0
  ];
};
```

Is that enough?
