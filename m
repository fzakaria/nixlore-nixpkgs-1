From: "andrewathalye" <andrewathalye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 10 Jan 2026 18:48:41 +0000
Message-ID: <391574.r3647134573@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#pullrequestreview-3647134573
X-GitHub-Login: andrewathalye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Graphical sessions do launch, but I’ve noticed both PipeWire and 3D acceleration don’t seem to work properly. PipeWire only shows the dummy output, even though the service is running and WirePlumber works, 3D acceleration works in X11 but not Wayland apps.
