From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.19 -> 0.4.20
Date: Fri, 10 Nov 2023 15:19:45 +0000
Message-ID: <265417.c1805922519@nixpkgs.nixlore.dev>
In-Reply-To: <265417@nixpkgs.nixlore.dev>
References: <265417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265417#issuecomment-1805922519
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I am not against a bit of help for building `jaxlib` @samuela :/
The issue seems to come from changes in XLA (the problematic `jax` commit is a bump in the XLA version).
Also, you can notice that I have needed to remove `boringssl` from the `tf_system_libs` as it was giving me an error.
