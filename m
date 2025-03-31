From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Mon, 31 Mar 2025 06:57:26 +0000
Message-ID: <391455.c2765300257@nixpkgs.nixlore.dev>
In-Reply-To: <391455@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#issuecomment-2765300257
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we need to have at least the program's main executable in `$out/bin`. Having non-executable dependencies in `$out/bin` is also not ideal.
