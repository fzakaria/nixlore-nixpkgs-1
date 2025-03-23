From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor fails for duplicate versions of same crate
Date: Sun, 23 Mar 2025 22:48:27 +0000
Message-ID: <359340.c2746523324@nixpkgs.nixlore.dev>
In-Reply-To: <359340@nixpkgs.nixlore.dev>
References: <359340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359340#issuecomment-2746523324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ... and https://github.com/deltachat/deltachat-desktop
> 
> Could you share which dependency is duplicated?

```
tauri-utils 2.2.0 (git+https://github.com/Simon-Laux/tauri?branch=add-is-always-on-top)
tauri-utils 2.2.0 (registry+https://github.com/rust-lang/crates.io-index)
```
