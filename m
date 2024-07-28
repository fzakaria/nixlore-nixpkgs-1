From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: vulkan fails to create a GPU accelerated window surface (Solution: Don't use AMDVLK)
Date: Sun, 28 Jul 2024 08:11:57 +0000
Message-ID: <330577.c2254387971@nixpkgs.nixlore.dev>
In-Reply-To: <330577@nixpkgs.nixlore.dev>
References: <330577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330577#issuecomment-2254387971
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I Just noticed that your GPU name in the logs is a bit odd. Mine has the ` (RADV NAVI21)` suffix, and as far as I remember it always showed up like that in applications. Yours doesn't – are you using the RADV driver from Mesa, or is there a chance you're using the proprietary amdvlk one?
