From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make haskellPackages.hnix-store-core roll forward
Date: Mon, 11 Dec 2023 10:23:53 +0000
Message-ID: <273490.c1849755281@nixpkgs.nixlore.dev>
In-Reply-To: <273490@nixpkgs.nixlore.dev>
References: <273490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273490#issuecomment-1849755281
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build haskellPackages.hnix

Didn't test that one but it seems it has too tight bounds `hnix >=0.16 && <0.17`
