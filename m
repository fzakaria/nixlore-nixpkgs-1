From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent revision broken sway while WLR_RENDER=vulkan
Date: Fri, 06 Sep 2024 16:35:17 +0000
Message-ID: <340114.c2334428876@nixpkgs.nixlore.dev>
In-Reply-To: <340114@nixpkgs.nixlore.dev>
References: <340114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340114#issuecomment-2334428876
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, initial thoughts are confusion. I am running Sway, my WLR_RENDERER is set to `vulkan`, and I've restarted today, so I should be on latest. Things seem okay for me. AMD CPU+iGPU + AMD dGPU.

My sway is `/nix/store/fky0wmivaqmi833f8ax31i5qghv8k3b6-sway-+4fe054c/bin/sway` so `4fe054c` rev of sway.
