From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 16.8.1 -> 16.9.2; nixos/gitlab: switch to sidekiq-cluster
Date: Thu, 07 Mar 2024 14:29:50 +0000
Message-ID: <287101.c1983625482@nixpkgs.nixlore.dev>
In-Reply-To: <287101@nixpkgs.nixlore.dev>
References: <287101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287101#issuecomment-1983625482
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, I also didn't find the time to push this forward on my own. Hope you're feeling better, health always comes first!

I've been running into an issue with gitlab pages, which _might_ be caused by the upgrade to 16.9.x, but I'm not sure.
What happens is that the artifact for the pages cannot be unpacked, because the `metadata.gz` file is empty. It's pretty weird, because workhorse seems to generate the metadata just fine.
