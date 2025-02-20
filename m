From: "lomenzel" <lomenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luanti: null context when constructing CivetServer
Date: Thu, 20 Feb 2025 16:04:43 +0000
Message-ID: <383670.c2671948114@nixpkgs.nixlore.dev>
In-Reply-To: <383670@nixpkgs.nixlore.dev>
References: <383670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2671948114
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guess i found out something. the --port option only sets the udp port but it allso tries to bind to tcp port 30000 regardles what port is specified. and if another instance of minetest is running, 30000 is already used. making it impossible to start a second instance even if using for example --port 30010

EDIT: udp -> tcp
