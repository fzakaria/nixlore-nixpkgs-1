From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 24.11: jetbrains.plugins.addPlugins no longer finds github-copilot
Date: Mon, 18 Nov 2024 12:22:37 +0000
Message-ID: <356840.c2482891065@nixpkgs.nixlore.dev>
In-Reply-To: <356840@nixpkgs.nixlore.dev>
References: <356840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356840#issuecomment-2482891065
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed with https://github.com/NixOS/nixpkgs/pull/355697 (they seemed to change it to what it was?)

But I am afraid if upstream changes the plugin name like this, we can't keep up announcing these breaking changes, since this is all automated
