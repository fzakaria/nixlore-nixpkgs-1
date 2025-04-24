From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduvpn-client: symlink share folder into package root
Date: Thu, 24 Apr 2025 10:36:35 +0000
Message-ID: <401237.c2827147600@nixpkgs.nixlore.dev>
In-Reply-To: <401237@nixpkgs.nixlore.dev>
References: <401237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401237#issuecomment-2827147600
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way I can make this easier upstream?

@jwijenbergh you can create some kinda `dist` target, like Gajim does (#350663), but at the moment it has to be set up explicitly
