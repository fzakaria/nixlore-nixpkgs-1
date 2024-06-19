From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/geoclue2: not working because Mozilla Location Service is retiring
Date: Wed, 19 Jun 2024 23:56:00 +0000
Message-ID: <321121.c2179587353@nixpkgs.nixlore.dev>
In-Reply-To: <321121@nixpkgs.nixlore.dev>
References: <321121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321121#issuecomment-2179587353
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/geoclue/geoclue/-/merge_requests/177 removes/disables MLS stuff in default config, the relevant NixOS options are `services.geoclue2.enable3G`, `services.geoclue2.enableWifi`, `services.geoclue2.geoProviderUrl`, `services.geoclue2.submissionUrl`.

cc @NixOS/freedesktop
