From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 16.8.1 -> 16.9.2; nixos/gitlab: switch to sidekiq-cluster
Date: Thu, 07 Mar 2024 16:54:37 +0000
Message-ID: <287101.c1983998148@nixpkgs.nixlore.dev>
In-Reply-To: <287101@nixpkgs.nixlore.dev>
References: <287101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287101#issuecomment-1983998148
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think 7f3a7ec183abb25b0fc7be764a7ece8cdaa7e60d fixes my issue. Either way, having multiple different closures for workhorse in the service, if you set the package option is _suboptimal_ IMO.
