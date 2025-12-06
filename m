From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sat, 06 Dec 2025 17:14:05 +0000
Message-ID: <423945.c3620715482@nixpkgs.nixlore.dev>
In-Reply-To: <423945@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#issuecomment-3620715482
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alejo7797 Is it better to fetch the public key in the derivation or include it as a file?

I asked in the #dev:nixos.org Matrix room and it's looking like `fetchFromGitHub` might be the way to go after all.

---

Edit: The reasoning is that the PGP signature verification does not need to be done during the build process but only when updating the `hash` argument to `fetchFromGitHub`.
