From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Wed, 16 Jul 2025 04:55:44 +0000
Message-ID: <402555.c3076740863@nixpkgs.nixlore.dev>
In-Reply-To: <402555@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#issuecomment-3076740863
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For clang have to import openmp from llvmPackages, though this may have version mismatches (#79818).
