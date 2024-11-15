From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scooter: init at 0.1.1
Date: Fri, 15 Nov 2024 23:33:06 +0000
Message-ID: <356310.c2480127470@nixpkgs.nixlore.dev>
In-Reply-To: <356310@nixpkgs.nixlore.dev>
References: <356310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356310#issuecomment-2480127470
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs!

One CI check is currently failing because your package is not properly formatted.
You must run `nixfmt` on your file to properly format it (you can get `nixfmt` from nixpkgs or simply by running `nix-shell` inside your cloned repo).

Also, the title of this PR should be the same as your commit message "scooter: init at 0.1.1".
