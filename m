From: "sreehax" <sreehax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtgreet: init at 2.0.1
Date: Tue, 27 Feb 2024 18:30:22 +0000
Message-ID: <291531.c1967356420@nixpkgs.nixlore.dev>
In-Reply-To: <291531@nixpkgs.nixlore.dev>
References: <291531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291531#issuecomment-1967356420
X-GitHub-Login: sreehax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I feel like a NixOS module would be for the best no matter what because the package tries to create /var/lib/qtgreet during build which is obviously not gonna work so I suppress it, and we need something to automatically create that directory (systemd.tmpfiles.rules). I took a look at the flake you linked in the qtgreet issue and it has almost everything I want (personally I use sway instead of greetwl so that I can configure a keyboard layout). Regardless, it's a good starting point.
