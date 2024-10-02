From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wayland: add gtk portal to all applicable compositors
Date: Wed, 02 Oct 2024 14:57:24 +0000
Message-ID: <342646.c2388879459@nixpkgs.nixlore.dev>
In-Reply-To: <342646@nixpkgs.nixlore.dev>
References: <342646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342646#issuecomment-2388879459
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracked in https://github.com/NixOS/nixpkgs/issues/345733, the root cause here is GNOME uses a different build of gtk portal, causing it to conflict.
