From: "haakemon" <haakemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: init at 1.4.15
Date: Wed, 28 Feb 2024 17:46:29 +0000
Message-ID: <291443.c1969520234@nixpkgs.nixlore.dev>
In-Reply-To: <291443@nixpkgs.nixlore.dev>
References: <291443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291443#issuecomment-1969520234
X-GitHub-Login: haakemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @haakemon Let's move the convo here since it's about the PR. Plasticity is chromium based 🙄, so those flags should work. According to this [arch wiki](https://wiki.archlinux.org/title/Chromium#Chromium_rendering_at_60_FPS_despite_using_a_display_with_a_higher_refresh_rate), the flags in that section should fix it when passed. However, I don't have a >60fps monitor do test this on, so if you could try and let me know I'll add it to the `.desktop` file.

I have two monitors (60 and 240hz), and I added `--use-gl=egl` as suggested in the wiki, and I now get 60fps max on the 60hz monitor, and 240fps on the 240hz monitor 👌

I also added the additional flags listed (`--ignore-gpu-blocklist --enable-gpu-rasterization`) but couldt tell any difference with them on, so not sure what they do
