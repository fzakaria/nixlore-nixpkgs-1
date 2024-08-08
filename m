From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: revert commit breaking authentication when brcmfmac is used
Date: Thu, 08 Aug 2024 08:35:18 +0000
Message-ID: <333091.c2275261931@nixpkgs.nixlore.dev>
In-Reply-To: <333091@nixpkgs.nixlore.dev>
References: <333091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333091#issuecomment-2275261931
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, applying this patch restores the wifi capabilities on my m1 macbook air
