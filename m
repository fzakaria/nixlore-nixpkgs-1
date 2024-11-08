From: "andreaskrath" <andreaskrath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.0.8
Date: Fri, 08 Nov 2024 23:38:23 +0000
Message-ID: <354565.c2465903804@nixpkgs.nixlore.dev>
In-Reply-To: <354565@nixpkgs.nixlore.dev>
References: <354565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354565#issuecomment-2465903804
X-GitHub-Login: andreaskrath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If possible, I think it would be better if it's built from source via `cargo-tauri.hook` — repacking binary artifacts from upstream should only be used for closed-source packages or as a last resort (e.g. exceedingly complicated compilation/circular dependencies/bootstrapping issues)

Been messing around with it for a couple of hours now and I don't think I can progress further or build it from source as is (although this is likely a skill issue).

NeoHtop is a tauri v2 application, but `cargo-tauri` for the time being is still in v1 (waiting on #346277).

I have tried overwriting the version of tauri in `cargo-tauri` similar to [this](https://github.com/NixOS/nixpkgs/blob/717248d7283b98c0ab5d5f67cff1ceaffbdd81be/pkgs/by-name/su/surrealist/package.nix#L25) but I have been unsuccessful and get some errors from the tauri derivation that I do not know how to get around.

So unless someone else wants to take a crack at it, I will probably not be able to progress further till `cargo-tauri` is updated to v2.

Should I move my PR to a draft for the time being?
