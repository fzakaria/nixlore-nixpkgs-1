From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 23 Apr 2025 16:35:18 +0000
Message-ID: <382902.c2824890802@nixpkgs.nixlore.dev>
In-Reply-To: <382902@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#issuecomment-2824890802
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If using an overlay, `final.callPackage` would be better (`final` should generally be preferred)
