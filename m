From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Certmgr fixes
Date: Wed, 14 Jan 2026 08:04:30 +0000
Message-ID: <379688.c3748307528@nixpkgs.nixlore.dev>
In-Reply-To: <379688@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688#issuecomment-3748307528
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb this practically vendors your patch from https://github.com/cloudflare/certmgr/pull/125 (I only found your PR just today). We were seeing similar issues of constant reissuance with Kubernetes `easyCerts` . Given it's been more than a year since the last certmgr update can we patch it in nixpkgs in the meantime?
