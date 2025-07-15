From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Passwords app crashes
Date: Tue, 15 Jul 2025 13:02:56 +0000
Message-ID: <425060.c3073514989@nixpkgs.nixlore.dev>
In-Reply-To: <425060@nixpkgs.nixlore.dev>
References: <425060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425060#issuecomment-3073514989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the replies! 

While simplifying I have found out the specific cause of the error. If you set `https = true;` in your minimal configuration it should crash on the dashboard and password panel.

The respective error message: `Cannot redeclare nix_decode_json_file()` (see above for more details).
