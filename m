From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metadata: init at 0.1.9
Date: Sat, 29 Jun 2024 10:53:16 +0000
Message-ID: <322773.r2149540789@nixpkgs.nixlore.dev>
In-Reply-To: <322773@nixpkgs.nixlore.dev>
References: <322773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322773#pullrequestreview-2149540789
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try moving `rustPlatform.bindgenHook` to `nativeBuildInputs` and removing `LIBCLANG_PATH`.
