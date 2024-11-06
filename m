From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify app deauthorizes me every reboot
Date: Wed, 06 Nov 2024 15:24:42 +0000
Message-ID: <352888.c2460060210@nixpkgs.nixlore.dev>
In-Reply-To: <352888@nixpkgs.nixlore.dev>
References: <352888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352888#issuecomment-2460060210
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something has been changed (it is not spotify update) between 18536bf04cd71abd345f9579158841376fdd0c5a and 4aa36568d413aca0ea84a1684d2d46f55dbabad7 nixpkgs and spotify now does not loses my authorization between boots. Or maybe it was home-manager update? You can check my [flake.lock update commit](https://github.com/nukdokplex/daac/commit/30a85372bbc94b195e5b069ffbb88384c7813592). If you have any idea what's changed and worked out - you are welcome!
