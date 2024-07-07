From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Sun, 07 Jul 2024 16:04:40 +0000
Message-ID: <325037.c2212495187@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2212495187
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems simple enough, but that would require me to change the derivation for miniflux to also ship the systemd service unit. Should I repurpose this PR?

if you're willing to that would be great! 


> Also, I am not entirely convinced if systemd.packages is actually a better approach. What if the user wants to override the unit, how is that handled under systemd.packages in comparison to the service config set that can be overriden?

you're entirely about to override everything in the unit without significant difference - and no one knows upstream better than upstream! they really ship a good unit so to me it is a clear win to utilize it
