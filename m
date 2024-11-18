From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.deviceTree: update doc
Date: Mon, 18 Nov 2024 21:42:08 +0000
Message-ID: <293983.c2484190756@nixpkgs.nixlore.dev>
In-Reply-To: <293983@nixpkgs.nixlore.dev>
References: <293983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293983#issuecomment-2484190756
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having `&{/soc} { ... }` in the example overlay is valuable: it makes the `&{/path}` syntax more discoverable, and i'm actively using that syntax w/o issue. if this is an old way of doing things and no longer recommended, maybe replace the example with the new way of doing the same thing? or if it is still valid, then why change it?
