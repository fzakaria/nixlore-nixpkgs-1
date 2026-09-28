From: "RichardFevrier" <RichardFevrier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cloudflared: move igress type from attrset to list of attrsets
Date: Mon, 28 Sep 2026 06:35:35 +0000
Message-ID: <417377.c5864742060@nixpkgs.nixlore.dev>
In-Reply-To: <417377@nixpkgs.nixlore.dev>
References: <417377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417377#issuecomment-5864742060
X-GitHub-Login: RichardFevrier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cloudflared ingress is evaluation order dependent so it should not have been an attrset in the first place, so yes your solution solves also that problem, well done! Hope this can be merged soon 🙏
