From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Wed, 18 Jun 2025 19:55:33 +0000
Message-ID: <417247.c2985523265@nixpkgs.nixlore.dev>
In-Reply-To: <417247@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#issuecomment-2985523265
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does the install phase check actually ensure?
> I mean, it does check if the go module has the plugins included

Yep, its there to check given plugins are included in the final binary and the plugin URIs + tags are the same as the ones in build info

> but when does the Szenario happen, where the build phase succeeds, but the plugin is not included properly?

I haven't encountered anything like this yet. The install check phase works like a assertion in case anything bad happens
