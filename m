From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: app fails to launch when clicking the icon
Date: Wed, 02 Apr 2025 18:01:31 +0000
Message-ID: <395542.c2773322683@nixpkgs.nixlore.dev>
In-Reply-To: <395542@nixpkgs.nixlore.dev>
References: <395542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395542#issuecomment-2773322683
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this issue with 0.47.8. It was working before.
I think the patching is the issue because the .desktop points to `$out/share/cursor/cursor` which isn't wrapped. `which cursor` returns `$out/share/bin/cursor` which works as expected.
