From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: migrate to by-name
Date: Sat, 23 Nov 2024 15:46:17 +0000
Message-ID: <358295.c2495518958@nixpkgs.nixlore.dev>
In-Reply-To: <358295@nixpkgs.nixlore.dev>
References: <358295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358295#issuecomment-2495518958
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks convoluted and having both qt5 and qt6 as args looks odd. 
The doc recommands this approach https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#recommendation-for-new-packages-with-multiple-versions
