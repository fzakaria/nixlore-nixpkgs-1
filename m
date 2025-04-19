From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 19 Apr 2025 09:37:04 +0000
Message-ID: <391574.c2816631487@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#issuecomment-2816631487
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess what we can do is by default have --no-drm and --seats=seat0 set in extraArgs. Have you tried passing --seats=seat0?

Also, the GPU being taken over by kmscon seems to be intended behavior unless it's set to fbcon
