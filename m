From: "sigmike" <sigmike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdevicechooser: init at 1.1
Date: Mon, 05 Aug 2024 07:30:27 +0000
Message-ID: <332235.c2268369127@nixpkgs.nixlore.dev>
In-Reply-To: <332235@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235#issuecomment-2268369127
X-GitHub-Login: sigmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you investigated why upstream doesn't install these by default?

I haven't. But I just looked at the Arch package and discovered they actually use a fork that doesn't require this generated header and uses the one provided by `vulkan-utility-libraries`. So this change to `vulkan-validation-layers` is no longer necessary. I made the change in 6756372f68c54c085b7f274ddbc106e89d874963.
