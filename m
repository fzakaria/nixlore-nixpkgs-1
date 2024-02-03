From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The UI of Spotify doesn't work (it shows a black screen)
Date: Sat, 03 Feb 2024 07:42:16 +0000
Message-ID: <285629.c1925200265@nixpkgs.nixlore.dev>
In-Reply-To: <285629@nixpkgs.nixlore.dev>
References: <285629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285629#issuecomment-1925200265
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue after updating today. `NIXOS_OZONE_WL=1` does work (ugly titlebar, though. yuck), but simply deleting the `spotify` folder in the `.cache` directory fixed it for good.
