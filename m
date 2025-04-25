From: "clotodex" <clotodex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland: Second monitor doesn't work
Date: Fri, 25 Apr 2025 18:21:07 +0000
Message-ID: <303153.c2831115013@nixpkgs.nixlore.dev>
In-Reply-To: <303153@nixpkgs.nixlore.dev>
References: <303153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303153#issuecomment-2831115013
X-GitHub-Login: clotodex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

solved again in rev 698214a32beb4f4c8e3942372c694f40848b360d
This was likely caused by something pulling in two versions of wayland.
