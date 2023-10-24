From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Tue, 24 Oct 2023 13:57:52 +0000
Message-ID: <261103.c1777267203@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1777267203
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ProminentRetail Does it really need cargo to build? I ask because I'm managing rust/cargo separately with rust-overlay

Lvim downloads and builds some of its tools at runtime. Some of these are rust. So not all the language integration will work without cargo.

That being said, I suspect removing cargo from this package (or removing it from a nixos config with .override) would cause no issues if systemPackages contains cargo.
