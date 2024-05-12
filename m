From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.11] nextcloud29: init at 29.0.0, nextcloud28: 28.0.4 -> 28.0.5, nextcloud27: 27.1.8 -> 27.1.9
Date: Sun, 12 May 2024 12:04:28 +0000
Message-ID: <308261.c2106223685@nixpkgs.nixlore.dev>
In-Reply-To: <308261@nixpkgs.nixlore.dev>
References: <308261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308261#issuecomment-2106223685
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which nixpkgs rev?
Also, as indicated by the error message, your data directory has uid 1000 as owner, but nextcloud seems to be 994. Why?
