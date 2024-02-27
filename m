From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: init at 1.4.15
Date: Tue, 27 Feb 2024 22:23:30 +0000
Message-ID: <291443.c1967751462@nixpkgs.nixlore.dev>
In-Reply-To: <291443@nixpkgs.nixlore.dev>
References: <291443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291443#issuecomment-1967751462
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haakemon Let's move the convo here since it's about the PR. Plasticity is chromium based 🙄, so those flags should work. According to this [arch wiki](https://wiki.archlinux.org/title/Chromium#Chromium_rendering_at_60_FPS_despite_using_a_display_with_a_higher_refresh_rate), the flags in that section should fix it when passed. However, I don't have a >60fps monitor do test this on, so if you could try and let me know I'll add it to the `.desktop` file.
