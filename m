From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ftb-app: init at 1.27.2
Date: Wed, 12 Mar 2025 17:52:44 +0000
Message-ID: <382405.c2718671339@nixpkgs.nixlore.dev>
In-Reply-To: <382405@nixpkgs.nixlore.dev>
References: <382405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382405#issuecomment-2718671339
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like darwin won't be supported since `ftb-app` DMGs are using APFS, which is not supported by undmg
