From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php{81,82,83,84}Extensions.pdo_dblib: fix broken condition
Date: Mon, 04 Nov 2024 17:07:34 +0000
Message-ID: <353492.c2455254418@nixpkgs.nixlore.dev>
In-Reply-To: <353492@nixpkgs.nixlore.dev>
References: <353492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353492#issuecomment-2455254418
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is wrong, per https://github.com/NixOS/nixpkgs/pull/353492#issuecomment-2453572101: although `pdo` builds fine on Darwin this is actually `pdo_dblib` which is still broken.
