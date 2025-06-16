From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: doesn't show up anywhere
Date: Mon, 16 Jun 2025 19:09:51 +0000
Message-ID: <417268.c2977776362@nixpkgs.nixlore.dev>
In-Reply-To: <417268@nixpkgs.nixlore.dev>
References: <417268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417268#issuecomment-2977776362
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tip: if you're unsure what binaries a package provides, do `nix-build -A '<nixpkgs>' ladybird` and inspect the `result/bin` directory.
