From: "huetremy" <huetremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homer: init at 24.04.1
Date: Mon, 10 Jun 2024 13:26:08 +0000
Message-ID: <315813.c2158379451@nixpkgs.nixlore.dev>
In-Reply-To: <315813@nixpkgs.nixlore.dev>
References: <315813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315813#issuecomment-2158379451
X-GitHub-Login: huetremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgraded version for now as 24.05.1 requires more recent pnpm (package.json says 9.1.4, error message says 9.1.2 when building v24.05.1).

I will write the nixos module and then upgrade when newer pnpm is available
