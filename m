From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: enable xdg.portal by default + use lib.mkDefault for enableWlrPortal
Date: Fri, 14 Jun 2024 16:08:59 +0000
Message-ID: <318759.c2168338531@nixpkgs.nixlore.dev>
In-Reply-To: <318759@nixpkgs.nixlore.dev>
References: <318759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318759#issuecomment-2168338531
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fufexan @Atemu #315827 needs to be backported with this as well. There was consensus to run this on unstable for a while and then backport it, I assume it (xdg autostart) did not cause any issues and should be fine to backport it now?
