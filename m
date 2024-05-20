From: "Nemo157" <Nemo157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest rustup update version breaks compilation
Date: Mon, 20 May 2024 18:25:44 +0000
Message-ID: <312661.c2120977458@nixpkgs.nixlore.dev>
In-Reply-To: <312661@nixpkgs.nixlore.dev>
References: <312661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312661#issuecomment-2120977458
X-GitHub-Login: Nemo157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching those binaries will make them _execute_, but they also need the `ld-wrapper` applied so that the binaries they build will also get patched automatically.
