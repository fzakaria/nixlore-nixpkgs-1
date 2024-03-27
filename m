From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.22.0 -> 0.22.2, python311Packages.transformers: 4.39.1 -> 4.39.2
Date: Wed, 27 Mar 2024 08:46:41 +0000
Message-ID: <299198.c2022227130@nixpkgs.nixlore.dev>
In-Reply-To: <299198@nixpkgs.nixlore.dev>
References: <299198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299198#issuecomment-2022227130
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> shows one package in the failing list that succeeds on master without this change.

Looks like it was just "bad luck". I re-ran `nixpkgs-review` and it has built fine this time.
