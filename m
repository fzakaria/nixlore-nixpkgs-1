From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backporting strategy for yazi plugins?
Date: Fri, 13 Jun 2025 07:09:18 +0000
Message-ID: <416356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416356
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the introduction of this version in stable, I've started getting warnings regarding https://github.com/sxyazi/yazi/pull/2752 using the ouch.yazi plugin (version [0-unstable-2025-04-12](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/ya/yazi/plugins/ouch/default.nix#L8)). Are the plugins going to be backported to match this change? If we don't intend on backporting the plugins, should this backport be reverted?

_Originally posted by @txkyel in https://github.com/NixOS/nixpkgs/issues/411810#issuecomment-2968780150_
            

---

The above comment led me to open this issue and ping all `yazi` and `yazi`-plugin maintainers here:

@eljamm                                                                                                                                                                                                                                                                                                                                                                                                                                      @khaneliman                                                                                                                                                                                                                                                                                                                                                                                                                          
@linsui                                                                                                                                                                                                                                                                                                                                                                                                                              
@uncenter                                                                                                                                            @xyenon  


What should our backporting strategy for plugins be?

As far as I can see were plugins backported before, so I think we should just backport everything and see how it goes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416356
