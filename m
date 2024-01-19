From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 09:53:14 +0000
Message-ID: <281814.c1900089301@nixpkgs.nixlore.dev>
In-Reply-To: <281814@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#issuecomment-1900089301
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, `-A` is supposed to point at the attribute in `default.nix`, not the file itself. I think `nix-shell --pure -A bsync` should work?
