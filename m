From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses: add eupl-v1.x-only variants
Date: Mon, 07 Jul 2025 21:43:21 +0000
Message-ID: <422788.c3046600190@nixpkgs.nixlore.dev>
In-Reply-To: <422788@nixpkgs.nixlore.dev>
References: <422788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422788#issuecomment-3046600190
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Admittedly I raised this because some of my own projects used it and because it seemed inconsistent with how Nixpkgs handled GPL licenses, but after some thinking I'm not sure this PR is a good solution given that it just introduces a different inconsistency and because there's no SPDX identifier to handle this case.
