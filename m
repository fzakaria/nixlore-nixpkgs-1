From: "higherorderfunctor" <higherorderfunctor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Bruno Golden Edition (MIT + Unfree)
Date: Tue, 16 Apr 2024 00:57:13 +0000
Message-ID: <304400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304400
X-GitHub-Login: higherorderfunctor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Same as https://github.com/NixOS/nixpkgs/issues/258765 but packaged from the binary release which includes the proprietary code.

From https://www.usebruno.com/pricing:

> The source code for Golden Edition features is proprietary.
> 
> [Perpetual Fallback License](https://www.usebruno.com/perpetual-fallback-license) that can be used on 2 devices, with 2 years of updates

The binary releases on GitHub do include the proprietary features.

I was able to repackage the x64 .deb version for myself.  I haven't verified the golden features yet other than confirming the option is now there to register on both Ubuntu and NixOS.  This option is not there when packaged from source.  When I get my license from my employer I plan to test it.  I mostly used [react-native-debugger](https://github.com/NixOS/nixpkgs/blob/c1a9cc8fdc7afa5ed1501d54bc746b4d045983ee/pkgs/development/tools/react-native-debugger/default.nix#L70) as a template.

https://github.com/higherorderfunctor/nixos-config/blob/dotfiles/overlays/bruno-overlay.nix

https://github.com/higherorderfunctor/nixos-config/blob/df336d268b0b5cb6b831e20cac516ad0b8da3e57/overlays/.nvfetcher/generated.json#L22

**Metadata**

* homepage URL:
* source URL: https://github.com/usebruno/bruno
* license: MIT + Unfree
* platforms: being an electron app, everything that's supported by electron

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304400
