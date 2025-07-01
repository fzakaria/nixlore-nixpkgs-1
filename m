From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgsql-tools: init at 2.0.6
Date: Tue, 01 Jul 2025 07:13:01 +0000
Message-ID: <421399.r2973784705@nixpkgs.nixlore.dev>
In-Reply-To: <421399@nixpkgs.nixlore.dev>
References: <421399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421399#pullrequestreview-2973784705
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Moin. A couple of notes + general ones:
- squash your edits of package.nix, new files are added in one go
- why not build the program from source? keeping libraries in /bin is no good
