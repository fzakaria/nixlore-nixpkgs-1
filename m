From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Mon, 03 Jun 2024 21:01:58 +0000
Message-ID: <315205.c2146116148@nixpkgs.nixlore.dev>
In-Reply-To: <315205@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#issuecomment-2146116148
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If X11 requires different deps, how about we split the package between tracy and tracy-x11? I'm sure there's more than zero happy X11 tracy users out there and I don't want to fight them over the steering wheel on who gets to use this program.
