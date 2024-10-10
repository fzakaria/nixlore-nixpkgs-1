From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 44.0 -> 44.1
Date: Thu, 10 Oct 2024 06:43:14 +0000
Message-ID: <347624.c2404176849@nixpkgs.nixlore.dev>
In-Reply-To: <347624@nixpkgs.nixlore.dev>
References: <347624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347624#issuecomment-2404176849
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are plugins that can make Hyprland experience easier/enable some features and functionalities, such as hy3, which makes Hyprland have manual tiling like Sway/i3.

Generally these plugins are not backwards compatible with older Hyprland versions, so each time Hyprland is updated, plugins are expected to be updated as well, else they'll cause build failure.

As you can see `hyprtrails` and `hypr-dynamic-cursors` can not be built anymore due to this PR, so they needs to be updated, if available.
