From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver-bin: 25.0.2 -> 25.0.4, improve update script
Date: Wed, 07 May 2025 09:12:54 +0000
Message-ID: <404824.c2857793954@nixpkgs.nixlore.dev>
In-Reply-To: <404824@nixpkgs.nixlore.dev>
References: <404824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404824#issuecomment-2857793954
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://nixpkgs-update-logs.nix-community.org/dbeaver-bin/2025-05-05.log
> The bot did not turn on automatic updates because the build failed. Need to fix build

I believe the failure is caused by our workaround to https://github.com/dbeaver/dbeaver/issues/37172 being outdated, I'll investigate it later.
