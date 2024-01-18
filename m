From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: clean-up post `stdenvAdapters.useLibsFrom: init`
Date: Thu, 18 Jan 2024 10:38:51 +0000
Message-ID: <281750.rc1457252974@nixpkgs.nixlore.dev>
In-Reply-To: <281750.patch.e515cf0d08a7@nixpkgs.nixlore.dev>
References: <281750@nixpkgs.nixlore.dev> <281750.patch.e515cf0d08a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281750#discussion_r1457252974
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix

This: https://github.com/NixOS/nixpkgs/blob/ff1232cf6302a9f7c488946b90997b9c108bc41e/pkgs/build-support/cc-wrapper/default.nix#L113-L114

used to be this:
https://github.com/NixOS/nixpkgs/blob/1a5bd697adecf27385b69352485baa52a6e02fe9/pkgs/build-support/cc-wrapper/default.nix#L567

Afaiu this was exactly the same logic as https://github.com/NixOS/nixpkgs/blob/1a5bd697adecf27385b69352485baa52a6e02fe9/pkgs/build-support/cc-wrapper/default.nix#L439-L441

...is that correct?
