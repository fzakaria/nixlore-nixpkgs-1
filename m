From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-gfm-alerts: init at 1.0.1
Date: Sun, 04 Aug 2024 14:18:41 +0000
Message-ID: <328747.c2267560245@nixpkgs.nixlore.dev>
In-Reply-To: <328747@nixpkgs.nixlore.dev>
References: <328747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328747#issuecomment-2267560245
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think perhaps mdformat-gfm is picked up first, and... for... reasons, mdformat-gfm-alerts isn't. and once mdformat-gfm is removed, i have no clue why mdformat-tables wouldn't be loaded.

could be an upstream issue. i only started using mdformat recently, but i haven't encountered this with other plugins.
