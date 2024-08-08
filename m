From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jreleaser-cli: init at 1.13.1
Date: Thu, 08 Aug 2024 01:59:11 +0000
Message-ID: <301914.c2274793944@nixpkgs.nixlore.dev>
In-Reply-To: <301914@nixpkgs.nixlore.dev>
References: <301914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301914#issuecomment-2274793944
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a Gradle setup hook now, so you may use that if you want. Additionally, for .git, you can try something like this https://github.com/NixOS/nixpkgs/blob/077024241bf96d432830741dd8de78d39a879e91/pkgs/by-name/pk/pkl/package.nix#L17-L27
