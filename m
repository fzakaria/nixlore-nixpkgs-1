From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: init at 0.13.0-alpha.0
Date: Wed, 08 May 2024 16:31:51 +0000
Message-ID: <310141.c2100963779@nixpkgs.nixlore.dev>
In-Reply-To: <310141@nixpkgs.nixlore.dev>
References: <310141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310141#issuecomment-2100963779
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to pass down the package name in the attr, so the command will be `nix-build -A keto`
