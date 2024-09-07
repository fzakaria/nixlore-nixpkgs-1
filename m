From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.05 X11 not support?
Date: Sat, 07 Sep 2024 16:03:53 +0000
Message-ID: <340305.c2335707849@nixpkgs.nixlore.dev>
In-Reply-To: <340305@nixpkgs.nixlore.dev>
References: <340305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340305#issuecomment-2335707849
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, actually, looking at your logs, you've got an Intel GPU, and your `services.xserver.videoDrivers` is set to `amdgpu`. Find out what's doing that and remove it.
