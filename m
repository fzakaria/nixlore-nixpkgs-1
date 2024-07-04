From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spiped: remove broken chmod's from preStart
Date: Thu, 04 Jul 2024 20:25:13 +0000
Message-ID: <324540.c2209532355@nixpkgs.nixlore.dev>
In-Reply-To: <324540@nixpkgs.nixlore.dev>
References: <324540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324540#issuecomment-2209532355
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PermissionsStartOnly` is long deprecated but this module still uses it 

maybe this PR is a good opportunity for cleaning that up
