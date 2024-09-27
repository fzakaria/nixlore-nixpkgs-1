From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscaled: after NetworkManager-wait-online
Date: Fri, 27 Sep 2024 22:32:36 +0000
Message-ID: <344678.r2334766974@nixpkgs.nixlore.dev>
In-Reply-To: <344678@nixpkgs.nixlore.dev>
References: <344678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344678#pullrequestreview-2334766974
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think the only good way to test this is to have it land in unstable and thereby hit people's weird systems.

Nobody has been able to repro the issue with this hacked into their config as of yet, so I think this might actually work around the issue.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
