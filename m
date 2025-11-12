From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] uboot: alias board-specific raspberry pi aarch64 builds to generic build
Date: Wed, 12 Nov 2025 10:39:49 +0000
Message-ID: <396156.c3521259856@nixpkgs.nixlore.dev>
In-Reply-To: <396156@nixpkgs.nixlore.dev>
References: <396156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396156#issuecomment-3521259856
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we should change the SD image to install only one uboot, this one, and we should make the other two aliases for this, and eventually remove the aliases.
