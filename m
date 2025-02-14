From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Fri, 14 Feb 2025 06:28:26 +0000
Message-ID: <352330.c2658389545@nixpkgs.nixlore.dev>
In-Reply-To: <352330@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#issuecomment-2658389545
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooof, totally forgot this one did not land yet, thanks for the heads up.

Yeah, "upstream" is actually a fork of swaylock, they synchronise their releases with their own upstream (our upstream upstream :D).

Let's try to bump that and add swaybg to the PATH.
 
 Edit: ah yeah, the bash completion… that's why this is lingering.
