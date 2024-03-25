From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libadwaita
Date: Mon, 25 Mar 2024 12:14:28 +0000
Message-ID: <298884.c2017869913@nixpkgs.nixlore.dev>
In-Reply-To: <298884@nixpkgs.nixlore.dev>
References: <298884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298884#issuecomment-2017869913
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libadwaita �[36m1.5.beta�[0m

> Run-time dependency �[1mappstream�[0m found: �[1;32mYES�[0m �[36m1.0.2�[0m

> nixpkgs rev: https://github.com/NixOS/nixpkgs/commit/19cbff58383a4ae384dea4d1d0c823d72b49d614

The gnome-46 branch has libadwaita 1.5.0 + appstream 1.0.1 and master has libadwaita 1.4.4 + appstream 1.0.2 so I don't know how you get these... I assume you ran into [libadwaita#818](https://gitlab.gnome.org/GNOME/libadwaita/-/issues/818) and the fix is [libadwaita!1068](https://gitlab.gnome.org/GNOME/libadwaita/-/merge_requests/1068)
