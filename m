From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: OpenXr software refuses to launch/render
Date: Sun, 09 Mar 2025 08:57:54 +0000
Message-ID: <387590.c2708744723@nixpkgs.nixlore.dev>
In-Reply-To: <387590@nixpkgs.nixlore.dev>
References: <387590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387590#issuecomment-2708744723
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I was wrong about wlx-overlay-s not working. It does, the current version on a quest 2 just defaults to no environment on the quest 2. I just need to figure out why the games can no longer see the openXR server anymore

Side note: I've discovered the extensive wlx-overlay-s configuration and I'm going to start spending time making a module for it
