From: "KodyVB" <KodyVB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: betterbird graphic bug
Date: Thu, 01 Feb 2024 00:15:28 +0000
Message-ID: <273848.c1920233313@nixpkgs.nixlore.dev>
In-Reply-To: <273848@nixpkgs.nixlore.dev>
References: <273848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273848#issuecomment-1920233313
X-GitHub-Login: KodyVB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the sample configuration from the NixOS Accelerated Video Playback page and tried it on my computer. It got rid of the vaapi errors, but still no luck. I then tried `MOZ_ENABLE_WAYLAND=0 betterbird` and still no luck. I updated my flakes, then updated my NixOS system and home-manager packages with the updated flakes (23.11), restarted my computer, and still had no luck. This is a weird bug.
