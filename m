From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Sun, 28 Apr 2024 17:15:20 +0000
Message-ID: <298641.c2081559896@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2081559896
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For `jq`: wouldn't it be better to add another `wrapProgram` to the `netdata` package rather than modify the service?

Hmm, we already have a bunch of things we have in systemd's unit path, I'm not sure what does that buy us? Putting it in the netdata package means rebuilding the package, putting it in the service means rebuilding the service unit.
