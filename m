From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonup-qt does not start
Date: Thu, 23 Jan 2025 22:47:17 +0000
Message-ID: <316005.c2611172262@nixpkgs.nixlore.dev>
In-Reply-To: <316005@nixpkgs.nixlore.dev>
References: <316005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316005#issuecomment-2611172262
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those who are still having this issue, please include the output when run with `QT_DEBUG_PLUGINS=1`. I still haven't been able to recreate this, so I'm not sure how to fix it. It's probably related to the app using a fhsenv based on the appimage, since many of its dependencies are not in nixpkgs.

> i also cant install `protonup-qt` since i switched from NVIDIA to a ryzen cpu with onboard GPU

What do you mean can't install it? That sounds like an unrelated issue.
