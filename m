From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdevicechooser: init at 1.1
Date: Mon, 05 Aug 2024 01:00:20 +0000
Message-ID: <332235.c2267988314@nixpkgs.nixlore.dev>
In-Reply-To: <332235@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235#issuecomment-2267988314
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package requires the generated headers from the vulkan-validation-layers package, so I added them to the install phase.

Have you investigated why upstream doesn't install these by default?
