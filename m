From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Tue, 03 Jun 2025 20:23:34 +0000
Message-ID: <413357.c2937072309@nixpkgs.nixlore.dev>
In-Reply-To: <413357@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#issuecomment-2937072309
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't worry! Getting this right is not easy and really needs some getting used to. We are all here to learn something.
I want to explain, why you have to to adapt the hashes also. When you just update the version and keep the same hash, nix will use the old source archive (for the old version) when building the "new" version. So you are not really building the new version, but just the old version again. This is why updates always not only update the version of the package, but also some hashes (at least the source hash and maybe dependency hashes).
I also built the newest version of your branch and can now confirm, that the correct version is built! Thank you very much for the patience in the process!
