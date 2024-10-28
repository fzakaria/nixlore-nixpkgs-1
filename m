From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdparanoia: fix darwin
Date: Mon, 28 Oct 2024 16:45:13 +0000
Message-ID: <351832.c2442106646@nixpkgs.nixlore.dev>
In-Reply-To: <351832@nixpkgs.nixlore.dev>
References: <351832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351832#issuecomment-2442106646
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fprintf` and `labs` ones in particular could be applied unconditionally and seem security‐relevant…
