From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2-gnutls: 1.8.0 -> 1.9.1
Date: Mon, 09 Dec 2024 08:32:12 +0000
Message-ID: <355866.c2527258898@nixpkgs.nixlore.dev>
In-Reply-To: <355866@nixpkgs.nixlore.dev>
References: <355866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355866#issuecomment-2527258898
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rethought the labeling.  It seems unlikely that anyone (beyond upstream knot-dns devs) uses functionality affected by this [CVE-2024-52811](https://github.com/ngtcp2/ngtcp2/security/advisories/GHSA-4gmv-gf46-r4g5).
