From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coredns: assign an optional priority variable to externalPlugins
Date: Thu, 05 Dec 2024 15:12:43 +0000
Message-ID: <361821.c2520588924@nixpkgs.nixlore.dev>
In-Reply-To: <361821@nixpkgs.nixlore.dev>
References: <361821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361821#issuecomment-2520588924
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've probably changed

> Right now, all newly added externalPlugins are put at the bottom of `plugin.cfg`, which gives them the lowest priority.

Which I don't know if is desired.
