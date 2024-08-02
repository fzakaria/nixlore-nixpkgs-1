From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpexs: 18.4.1 -> 20.1.0
Date: Fri, 02 Aug 2024 01:28:22 +0000
Message-ID: <331554.c2264319027@nixpkgs.nixlore.dev>
In-Reply-To: <331554@nixpkgs.nixlore.dev>
References: <331554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331554#issuecomment-2264319027
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have flakes enabled you can use `nix run .#jpexs` in your nixpkgs fork to test it out. You can also use `nixpkgs-review pr --print-result 331554` and paste the output here, which would also let you test the binary in `./result`.
