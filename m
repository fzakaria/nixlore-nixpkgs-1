From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Sat, 16 Nov 2024 02:53:36 +0000
Message-ID: <355785.c2480353270@nixpkgs.nixlore.dev>
In-Reply-To: <355785@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#issuecomment-2480353270
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've attempted to add, on this latest force push, an option to manually specify the configFolder in case someone wanted to configure that separately. It mostly works, except when I specify a pqath in my home. Any other random path seems to work? Anyone knows why's that? I added ReadWritePaths = cfg.configFolder; which should have made that work I think?
