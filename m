From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] intel-oneapi.{base,hpc}kit: init at 2025.2.0.592, 2025.2.0.575
Date: Thu, 17 Jul 2025 20:44:58 +0000
Message-ID: <424900.c3085418191@nixpkgs.nixlore.dev>
In-Reply-To: <424900@nixpkgs.nixlore.dev>
References: <424900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424900#issuecomment-3085418191
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SYCL works as well, you simply have to replace `$(nix build --print-out-paths nixpkgs#clang)/resource-root` with `$(nix build --print-out-paths nixpkgs#intel-oneapi-basekit)/opt/intel/oneapi/compiler/latest/lib/clang/21`.
