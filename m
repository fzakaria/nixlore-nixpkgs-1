From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: setting powerMangement.enable when generating hardware config on a laptop
Date: Wed, 19 Jun 2024 01:22:12 +0000
Message-ID: <320885.c2177346314@nixpkgs.nixlore.dev>
In-Reply-To: <320885@nixpkgs.nixlore.dev>
References: <320885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320885#issuecomment-2177346314
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

n-g-c is just a suggestion in most cases, it's not necessarily a final config. If you're talking more about discoverability, would a comment suggesting "enable this on laptops" suffice? I'm not sure how we'd reliably detect if a machine is a laptop and generate the config as such.
