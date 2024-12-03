From: "charging1948" <charging1948@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam.fontPackages
Date: Tue, 03 Dec 2024 10:42:25 +0000
Message-ID: <361328.c2514184342@nixpkgs.nixlore.dev>
In-Reply-To: <361328@nixpkgs.nixlore.dev>
References: <361328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361328#issuecomment-2514184342
X-GitHub-Login: charging1948
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it helps in your case, but i fixed it by transitioning all nerdfonts (i defined in fonts.packages) to the new namespace.
