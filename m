From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.beta: 560.31.02 -> 565.57.01
Date: Wed, 23 Oct 2024 22:17:05 +0000
Message-ID: <350530.c2433570158@nixpkgs.nixlore.dev>
In-Reply-To: <350530@nixpkgs.nixlore.dev>
References: <350530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350530#issuecomment-2433570158
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is in fact just a freeze, so there isn't anything useful in the logs. Here are the logs with WAYLAND_DEBUG=1 though:

You might need to look in either your wayland server or kernel log. The mention of a channel error makes me think something on the wayland server side is going wrong.

I've also been running this version for a day and so far haven't run into any new issues, so its probably fine to merge as this is a beta release.
