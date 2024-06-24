From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rubyfmt
Date: Mon, 24 Jun 2024 19:10:00 +0000
Message-ID: <320722.c2187230357@nixpkgs.nixlore.dev>
In-Reply-To: <320722@nixpkgs.nixlore.dev>
References: <320722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320722#issuecomment-2187230357
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GaetanLepage, could you give https://github.com/NixOS/nixpkgs/pull/322233 a try? I've made the package work for me by allowing build warnings (`unused variable` was what was causing errors).
