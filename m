From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Wed, 09 Jul 2025 13:23:42 +0000
Message-ID: <413422.c3052663598@nixpkgs.nixlore.dev>
In-Reply-To: <413422@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#issuecomment-3052663598
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about https://github.com/nextcloud/server/blob/3da74810b53947cf57b8e12fcca75f325fbe62a4/core/shipped.json#L57? AFAICT all those apps would now get disabled, unless they are all added manually to `enabledApps`. This would be breaking behavior and also generally unexpected. Maybe a second option `disabledApps` needs to be added to allow disabling these apps? It would get quite to implement and configure, so I'm not sure that it's a good idea.
