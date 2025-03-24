From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.177.11 -> 0.178.5
Date: Mon, 24 Mar 2025 07:05:10 +0000
Message-ID: <391630.c2747085402@nixpkgs.nixlore.dev>
In-Reply-To: <391630@nixpkgs.nixlore.dev>
References: <391630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391630#issuecomment-2747085402
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new version fails to build on my system with
> 
> ```
> error: could not find `cargo-about` in registry `crates-io` with version `^0.6`
> ```

Yes, sorry for this mishap. It has been fixed since then (https://github.com/NixOS/nixpkgs/pull/392319).
Please, wait for the fix to propagate in the unstable channels.
