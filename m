From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: do not force wayland platform in gappsWrapperArgs
Date: Thu, 03 Oct 2024 16:09:07 +0000
Message-ID: <346189.c2391802682@nixpkgs.nixlore.dev>
In-Reply-To: <346189@nixpkgs.nixlore.dev>
References: <346189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346189#issuecomment-2391802682
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well this could be a me specific/Hyprland issue with XWayland.

or some general issue with different envs? I kinda would like to see this resolved before merging, I don't want to cause any further troubles. Else we will probably really have to revert the original change like @toonn proposed.
