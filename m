From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm-qt: no window class name provided to `hyprland` window manager
Date: Thu, 25 Apr 2024 13:41:39 +0000
Message-ID: <306366.c2077224930@nixpkgs.nixlore.dev>
In-Reply-To: <306366@nixpkgs.nixlore.dev>
References: <306366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306366#issuecomment-2077224930
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Schweber does pcmanfm-qt have a wrapper that might interfere?

Something must be interfering. As you're knowledgeable with packaging in Nixos i was hoping that you have an idea.

As multiple `qt` applications seem to be affected, i guess that there has maybe been a change in the update to `qt 6` that broke the propagation of the app id.

@K900 @SuperSandro2000 Might that be the case? Are qt programs in `plasma 6` also affected by missing their app id?
