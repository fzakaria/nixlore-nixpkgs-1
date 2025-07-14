From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Mon, 14 Jul 2025 20:55:01 +0000
Message-ID: <421740.c3070954889@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#issuecomment-3070954889
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed 25.05 is still on libxml 2.13.8 because 2.14+ had a bunch of breaks. It might make sense to backport the patch you adjusted to stable (which is an entirely separate PR to be fair). If you want to open that i'd be happy to review, if not i'll pick that patch into stable tomorrow.
