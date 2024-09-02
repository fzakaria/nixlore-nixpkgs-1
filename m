From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melodeon: init at 0.4.1
Date: Mon, 02 Sep 2024 16:11:30 +0000
Message-ID: <337782.c2325048024@nixpkgs.nixlore.dev>
In-Reply-To: <337782@nixpkgs.nixlore.dev>
References: <337782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337782#issuecomment-2325048024
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edgar-vincent Welcome to nixpkgs. You can try `nix-build /path/to/nixpkgs -A package-name` or `nix build /path/to/nixpkgs#package-name` to build it manully and make sure pass CI. The output will be linked to $PWD/out
