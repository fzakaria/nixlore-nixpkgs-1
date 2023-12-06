From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Home Assistant Custom Component Errata
Date: Wed, 06 Dec 2023 03:11:31 +0000
Message-ID: <269940.c1842015046@nixpkgs.nixlore.dev>
In-Reply-To: <269940@nixpkgs.nixlore.dev>
References: <269940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269940#issuecomment-1842015046
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think this will work. Let's give it a try and if nothing breaks (yeah, prometheus-sensor becomes prometheus_sensor, so what?) we'll backport.
