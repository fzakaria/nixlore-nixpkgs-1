From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decent Sampler VST Error
Date: Sat, 30 Nov 2024 13:01:21 +0000
Message-ID: <349256.c2508955234@nixpkgs.nixlore.dev>
In-Reply-To: <349256@nixpkgs.nixlore.dev>
References: <349256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349256#issuecomment-2508955234
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I realized I had to manually add the `/run/current-system/sw/lib/vst/` and `/run/current-system/sw/lib/vst3` folders inside the plugin-locations option within bitwig. Am getting the same error.
