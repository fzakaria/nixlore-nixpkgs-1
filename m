From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {gst_all_1.*,python3Packages.gst-python}: 1.24.7 -> 1.24.9
Date: Mon, 25 Nov 2024 14:55:27 +0000
Message-ID: <358564.c2498245902@nixpkgs.nixlore.dev>
In-Reply-To: <358564@nixpkgs.nixlore.dev>
References: <358564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358564#issuecomment-2498245902
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I’m sorry, I just reacted to the commit message before checking the diff :) We generally prefer one package bump per commit, `nix-update --commit -f .` should help automate that when there’s a bunch of them like here.
