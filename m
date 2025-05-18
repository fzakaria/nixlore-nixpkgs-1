From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Sun, 18 May 2025 09:29:49 +0000
Message-ID: <369540.c2888883743@nixpkgs.nixlore.dev>
In-Reply-To: <369540@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#issuecomment-2888883743
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `lib.optionals` everywhere, it's better to have explicit list symbols and it is also easier for newcomers when reading Nix code.
