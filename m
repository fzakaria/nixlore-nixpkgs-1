From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome: rewrites doesnt get written in the AdGuardHome.yaml
Date: Wed, 05 Feb 2025 18:38:38 +0000
Message-ID: <379646.c2637728257@nixpkgs.nixlore.dev>
In-Reply-To: <379646@nixpkgs.nixlore.dev>
References: <379646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379646#issuecomment-2637728257
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried setting `services.adguardhome.mutableSettings` to `false`?
