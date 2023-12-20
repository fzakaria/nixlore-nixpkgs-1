From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.system-monitor-next: Patch to fix runtime errors
Date: Wed, 20 Dec 2023 02:33:05 +0000
Message-ID: <274140.c1863758250@nixpkgs.nixlore.dev>
In-Reply-To: <274140@nixpkgs.nixlore.dev>
References: <274140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274140#issuecomment-1863758250
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> settings aren’t shared

It does still [use](https://github.com/mgalgs/gnome-shell-system-monitor-applet/blob/c19ea72139eeff15a5efb8c8648a8894a1ae3a8b/system-monitor-next%40paradoxxx.zero.gmail.com/metadata.json#L7) the `org.gnome.shell.extensions.system-monitor` namespace.
