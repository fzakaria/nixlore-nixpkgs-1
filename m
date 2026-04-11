From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: replace 'text' with structured PAM rules
Date: Sat, 11 Apr 2026 02:00:17 +0000
Message-ID: <420889.c4227746286@nixpkgs.nixlore.dev>
In-Reply-To: <420889@nixpkgs.nixlore.dev>
References: <420889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420889#issuecomment-4227746286
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rebased.
- Re-ran the regex procedure, which added changes for `plasma-login-manager`.
- Added some parens so that `nix fmt` is no longer needed, which should reduce the frequency of merge conflicts.
