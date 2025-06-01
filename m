From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc-scripts: fix static
Date: Sun, 01 Jun 2025 18:20:25 +0000
Message-ID: <412936.r2885903593@nixpkgs.nixlore.dev>
In-Reply-To: <412936@nixpkgs.nixlore.dev>
References: <412936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412936#pullrequestreview-2885903593
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, thanks for the pointer.  I'm sure I still don't grok all the intricacies, but a message like `vpnc-scripts: fix statically-linked build (unsupported by systemd)` would've been enough.  Though maybe too specific -- `vpnc-scripts: avoid referencing systemd on platforms that don't support it` is also fine IMO.

Anyway, approving the code change; I'll leave it to those with commit access to decide how much to quibble about the commit message.

Reviewed-by: jerith666 <jerith666@users.noreply.github.com>
