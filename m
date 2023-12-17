From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libpeas, libpeas2: Fix Python loader
Date: Sun, 17 Dec 2023 15:41:01 +0000
Message-ID: <273060.r1785457495@nixpkgs.nixlore.dev>
In-Reply-To: <273060@nixpkgs.nixlore.dev>
References: <273060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273060#pullrequestreview-1785457495
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like we probably can still explicitly preserve pygobject3 if the app itself or the built-in plugins themselves require it in a direct way, e.g. [even without plugins, I believe pitivi still needs pygobject3](https://github.com/GNOME/pitivi/blob/2023.03.0/pitivi/application.py#L24)
