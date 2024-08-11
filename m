From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dmenu-rs: Activate all mainline plugins
Date: Sun, 11 Aug 2024 00:29:30 +0000
Message-ID: <333733.c2282327505@nixpkgs.nixlore.dev>
In-Reply-To: <333733@nixpkgs.nixlore.dev>
References: <333733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333733#issuecomment-2282327505
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @jceb, I think a `dmenu-rs-full` package is a great idea!

When originally adding the package I wanted to make plugins configurable through override flags, but at the time I couldn't figure out how to do that and so left it for later. An alternative, plugin-enabled package sounds like it might be easier.

Were you able to get an overlay or something similar working locally that layers on plugins?
