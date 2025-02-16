From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 16 Feb 2025 16:11:09 +0000
Message-ID: <369283.c2661502935@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2661502935
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, to address the pre-fetching overhead, maybe we could file a feature request to the Typst upstream asking for a checksum-fetching API. I filed an issue in the OpenVSX project and ask if they can add such functionality to their RESTful API (eclipse/openvsx#311) and got positive response.
