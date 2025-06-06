From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Leverage new top-level `libc` in bootstrap, and simplify
Date: Fri, 06 Jun 2025 19:37:33 +0000
Message-ID: <414573.rc2132812495@nixpkgs.nixlore.dev>
In-Reply-To: <414573.rc2132811058@nixpkgs.nixlore.dev>
References: <414573@nixpkgs.nixlore.dev> <414573.rc2132811058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414573#discussion_r2132812495
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix

Well, it can't really be changed on Darwin --- it's a “Any color the customer wants, as long as it’s black." situation. I don't care if those references change or not.
