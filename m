From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstyle: init at 0.11.5
Date: Fri, 29 Mar 2024 09:49:15 +0000
Message-ID: <299932.c2026964477@nixpkgs.nixlore.dev>
In-Reply-To: <299932@nixpkgs.nixlore.dev>
References: <299932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299932#issuecomment-2026964477
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix builds software in total isolation, even isolated from the Git files. Therefore, relying on something else than Git is a good idea. So yeah, maybe reading it from `cargo.toml` would be a better choice.
