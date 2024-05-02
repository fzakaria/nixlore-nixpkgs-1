From: "iamcult" <iamcult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM does not inherit XKB layout
Date: Thu, 02 May 2024 15:42:38 +0000
Message-ID: <307882.c2090844213@nixpkgs.nixlore.dev>
In-Reply-To: <307882@nixpkgs.nixlore.dev>
References: <307882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307882#issuecomment-2090844213
X-GitHub-Login: iamcult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using services.xserver.xkb options should fix that.

But my initial report here is that SDDM isn't inheriting what I have set in the xserver.xkb options (neither is plasma 6, but that can be configured in settings). Maybe I'm misunderstanding what you're saying here?
