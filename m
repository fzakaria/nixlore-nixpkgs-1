From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Mon, 18 Aug 2025 20:26:43 +0000
Message-ID: <391574.c3198317198@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#issuecomment-3198317198
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Start testing again. Having more than 1 session doesn't seem to give it a stroke anymore.

There's not much we can do for DRM yet (well, we could still use the patch that enables kmscon to release the GPU but you'd have to run a wrapper beforehand launching something like Sway when kmscon is running using DRM)
