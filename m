From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: fix byte index bounds checking
Date: Thu, 17 Oct 2024 12:56:01 +0000
Message-ID: <349230.c2419473773@nixpkgs.nixlore.dev>
In-Reply-To: <349230@nixpkgs.nixlore.dev>
References: <349230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349230#issuecomment-2419473773
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer to see it closed. If the overlay is not working, you can still revert to 0.10.1, people can cherry-pick this as well.Patching software like that doesn't scale, also it makes upstream work more difficult.
