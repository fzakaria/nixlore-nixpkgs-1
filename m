From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchYarnDeps: properly accept src argument
Date: Wed, 26 Jun 2024 01:12:27 +0000
Message-ID: <319623.c2190327682@nixpkgs.nixlore.dev>
In-Reply-To: <319623@nixpkgs.nixlore.dev>
References: <319623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319623#issuecomment-2190327682
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, the rebuild was caused by an instance of https://github.com/NixOS/nixpkgs/issues/301014 which we fixed in 882cf1800592fa033666c47b5b0ce4a3435b5c64; causing one more rebuild but that should be the last.
