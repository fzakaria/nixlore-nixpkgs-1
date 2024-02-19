From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: add extensions and update script
Date: Mon, 19 Feb 2024 10:47:18 +0000
Message-ID: <281739.c1952182205@nixpkgs.nixlore.dev>
In-Reply-To: <281739@nixpkgs.nixlore.dev>
References: <281739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281739#issuecomment-1952182205
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the release of `nix` 2.20.0, the [invocation](https://github.com/NixOS/nixpkgs/pull/281739/files#diff-0ccb3fcabda1dcdb79944a946413b11a63275f8baa1166db7b4dd4d074afa5e0R36) of `nix hash to-sri ...` could be modified to `nix hash convert --to sri ...` (see [release docs](https://nixos.org/manual/nix/stable/release-notes/rl-2.20.html)). Should I do this right now? I wouldn't know how, though. I'd need to force the script to run `nix` >= 2.20.0.

Oh, I missed this command. I think we shouldn't use new/experimental CLI in nixpkgs. I suggest to replace it with `nix-hash --to-sri`. This is actually a good example of the reason why we should stick with old CLI until the new one is stable.
