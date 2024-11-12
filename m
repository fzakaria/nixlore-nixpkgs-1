From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_25: init at 2.25.2
Date: Tue, 12 Nov 2024 21:39:43 +0000
Message-ID: <355350.c2471638636@nixpkgs.nixlore.dev>
In-Reply-To: <355350@nixpkgs.nixlore.dev>
References: <355350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355350#issuecomment-2471638636
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both failures are due to `tests/functional/ca/repl.sh` failing, and retrying does not seem to help.
