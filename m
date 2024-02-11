From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 11 Feb 2024 18:48:03 +0000
Message-ID: <274052.c1937836112@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#issuecomment-1937836112
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mweinelt @RaitoBezarius Maybe there has been some miscommunication, I'm frustrated because I don't have a stake in the package existing or not. From my perspective, the package shouldn't concern me at all unless it is going to somehow misrepresent the project. Yet I keep having my attention brought to it. I'm sorry for venting my frustration but this has been a bad experience for me.

This is understandable, this package is an important piece (so there are more efforts to get into a proper shape), using Node.js, a delicate and difficult ecosystem for our constraints, using Yarn (a builder for which we don't have really maintainers anymore, and we have to resort to hacks to support it), in the ecosystem of Matrix (where there's an integration test and a complicated NixOS module).

This is really a hard package / ecosystem, and I am sorry we have to annoy you.
