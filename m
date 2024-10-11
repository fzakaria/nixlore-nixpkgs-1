From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.txtai: 7.3.0 -> 7.4.0 plus fixes
Date: Fri, 11 Oct 2024 07:37:53 +0000
Message-ID: <347622.c2406735659@nixpkgs.nixlore.dev>
In-Reply-To: <347622@nixpkgs.nixlore.dev>
References: <347622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347622#issuecomment-2406735659
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` result

`aarch64-linux` failure is caused by `faiss` being broken (fixed in #347735).
