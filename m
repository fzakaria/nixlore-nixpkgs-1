From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: init at 1.8.1
Date: Sat, 12 Oct 2024 17:16:31 +0000
Message-ID: <348118.c2408631597@nixpkgs.nixlore.dev>
In-Reply-To: <348118@nixpkgs.nixlore.dev>
References: <348118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348118#issuecomment-2408631597
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixfmt-check` is failing because of deps.nix. This is currently by design and there is no consensus on formatting these: https://github.com/NixOS/nixpkgs/pull/325053
