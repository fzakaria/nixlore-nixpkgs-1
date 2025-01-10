From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: blas (pkgsStatic)
Date: Fri, 10 Jan 2025 08:54:03 +0000
Message-ID: <372554.c2582091746@nixpkgs.nixlore.dev>
In-Reply-To: <372554@nixpkgs.nixlore.dev>
References: <372554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372554#issuecomment-2582091746
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried fixing this recently. It is not super trivial since a bunch of the derivation logic depends on canonicalExtension.
