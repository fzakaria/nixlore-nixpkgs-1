From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sddm: a bunch of kwin-related fixes
Date: Mon, 02 Sep 2024 06:25:21 +0000
Message-ID: <337749.c2323909526@nixpkgs.nixlore.dev>
In-Reply-To: <337749@nixpkgs.nixlore.dev>
References: <337749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337749#issuecomment-2323909526
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The greeter would simply crash immediately because it didn't find layer-shell-qt.
