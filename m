From: "genebean" <genebean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Sun, 25 Jan 2026 14:57:30 +0000
Message-ID: <423867.c3796800167@nixpkgs.nixlore.dev>
In-Reply-To: <423867@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#issuecomment-3796800167
X-GitHub-Login: genebean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out migration is a breeze now! 
1. Make sure the docker version is updated (ideally to the same as the nix one)
2. Go to your account page and click export user data
3. In the nix version, update the default account to match the old instance’s 
4. In nix, set nginx’s client_max_body_size to something larger than your export so that uploads do fail (I picked 200m as that covers future large GeoJSON files and such)
5. Go to the account page and click import user data.
6. Shortly you will see all the things back! The only difference is you will need to update clients that use the api with a new key. 

I’m going to try to write up a wiki page today too
