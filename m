From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-studio: fix wayland support
Date: Wed, 09 Oct 2024 18:36:35 +0000
Message-ID: <347494.r2357904469@nixpkgs.nixlore.dev>
In-Reply-To: <347494@nixpkgs.nixlore.dev>
References: <347494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347494#pullrequestreview-2357904469
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, could you add an override as well that will force Wayland, if needed?

`android-studio.override { forceWayland = true; }` it should default to false ofcourse.

Enabling the override will always pass `-Dawt.toolkit.name=WLToolkit`

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
