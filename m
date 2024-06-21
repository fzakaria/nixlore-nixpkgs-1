From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Fri, 21 Jun 2024 23:04:02 +0000
Message-ID: <314440.c2183563666@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2183563666
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Fix `services.radicle.httpd.nginx = null;`
- [X] Rebase after https://github.com/NixOS/nixpkgs/pull/321299
- [X] Include https://github.com/NixOS/nixpkgs/pull/321580 to still have `radicle-httpd` (will drop it once it's merged).
