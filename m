From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bat: fix settings type handling
Date: Mon, 24 Mar 2025 06:07:40 +0000
Message-ID: <392495.c2746990443@nixpkgs.nixlore.dev>
In-Reply-To: <392495@nixpkgs.nixlore.dev>
References: <392495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392495#issuecomment-2746990443
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay i have changed it
and the quote removal was intentional - pkgs.formats.keyValue automatically adds quotes when needed (for values with spaces)
