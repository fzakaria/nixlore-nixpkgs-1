From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadershark: init at 0.1
Date: Wed, 10 Jan 2024 14:50:26 +0000
Message-ID: <278171.c1884994914@nixpkgs.nixlore.dev>
In-Reply-To: <278171@nixpkgs.nixlore.dev>
References: <278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278171#issuecomment-1884994914
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why this happens?

`pkgs.epoxy` exists and ofborg is complaining about not existing, I removed the unused parameters here, local build cache hits because the eval generates the exact same derivations.
