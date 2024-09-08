From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 11.2.0 -> 11.1.5
Date: Sun, 08 Sep 2024 18:34:10 +0000
Message-ID: <340465.c2336781902@nixpkgs.nixlore.dev>
In-Reply-To: <340465@nixpkgs.nixlore.dev>
References: <340465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340465#issuecomment-2336781902
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhendric I do the updates on my own regularly and the last three times the bot jumped was because it attempted a downgrade (https://github.com/nix-community/nixpkgs-update/issues/398). Would it be possible to exclude Grafana?

I know in theory how to do it myself, but no idea if the `prefixOf` matches against the full drv name and in that case other packages would be affected as well.
