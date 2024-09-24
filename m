From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: add a warning about its experimental state
Date: Tue, 24 Sep 2024 17:51:04 +0000
Message-ID: <344251.c2371936515@nixpkgs.nixlore.dev>
In-Reply-To: <344251@nixpkgs.nixlore.dev>
References: <344251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344251#issuecomment-2371936515
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a shitty situation, but I think maybe it's best to just let it behave the way it does upstream.

https://nexus-mods.github.io/NexusMods.App/users/Uninstall/

What happens if you take their advice and do `NexusMods.App uninstall-app`?

Sorry, I just realised you mentioned that in your warning message.  I assume it works then?  If so, I think the upstream docs explain the problem in a suitable way for nixpkgs users...
