From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak_client Hotkey Binding not working
Date: Sun, 31 Dec 2023 20:10:15 +0000
Message-ID: <276136.c1873030580@nixpkgs.nixlore.dev>
In-Reply-To: <276136@nixpkgs.nixlore.dev>
References: <276136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276136#issuecomment-1873030580
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce; just bound a keyboard button on X11 (i3). My nixpkgs is cfc3698c31b1fb9cdcf10f36c9643460264d0ca8.

It's indeed forced to xcb due to issues in earlier versions. Those might be resolved by now though (I haven't really checked) but that's a separate issue.
