From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centerpiece: 1.0.0 -> 1.1.0
Date: Mon, 03 Jun 2024 15:21:56 +0000
Message-ID: <316778.c2145497573@nixpkgs.nixlore.dev>
In-Reply-To: <316778@nixpkgs.nixlore.dev>
References: <316778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316778#issuecomment-2145497573
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked the backtrace and read "MangoHud". It is enabled by default on my system, and setting `MANGOHUD=0` to disable the Vulkan layer fixes the segfault for me.
