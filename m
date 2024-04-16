From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.llama-index-core: fix `pythonImportCheck` failures for dependent packages
Date: Tue, 16 Apr 2024 21:24:55 +0000
Message-ID: <304636.c2059946838@nixpkgs.nixlore.dev>
In-Reply-To: <304636@nixpkgs.nixlore.dev>
References: <304636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304636#issuecomment-2059946838
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures on Darwin are the result of a hash mismatch for `python3Packages.pulsar-client` fixed in #304363.

Build failures on `aarch64-linux` are the a result of `python3Packages.chromadb` failing to build as noted in a comment [here](https://github.com/NixOS/nixpkgs/pull/304363#issuecomment-2057929591).
