From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] blanket: 0.6.0 -> 0.7.0
Date: Wed, 01 May 2024 07:00:00 +0000
Message-ID: <308159.c2088065591@nixpkgs.nixlore.dev>
In-Reply-To: <308159@nixpkgs.nixlore.dev>
References: <308159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308159#issuecomment-2088065591
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this version update requires `libadwaita` 1.5.0 which is not yet available on nixpkgs. It is expected to be updated as part of GNOME-46 PR https://github.com/NixOS/nixpkgs/pull/291339 

Please hold off until the PR is merged (or you can target the gnome-46 branch I think?)
