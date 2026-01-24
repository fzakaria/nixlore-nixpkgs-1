From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tensorflow-gpu` build failure on x86_64-linux as of `b2b2c220`
Date: Sat, 24 Jan 2026 00:43:11 +0000
Message-ID: <287648.c3793245677@nixpkgs.nixlore.dev>
In-Reply-To: <287648@nixpkgs.nixlore.dev>
References: <287648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287648#issuecomment-3793245677
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build -A python313Packages.tensorflowWithCuda works fine
