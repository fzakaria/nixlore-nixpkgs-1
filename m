From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: Include all apps
Date: Sun, 14 Sep 2025 16:58:16 +0000
Message-ID: <418955.c3289687766@nixpkgs.nixlore.dev>
In-Reply-To: <418955@nixpkgs.nixlore.dev>
References: <418955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418955#issuecomment-3289687766
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your approach is good, but how do we handle updates? It's a lot of effort to test all app updates and then also all updates for every new major server version. Especially the latter is basically impossible as soon as there are more than a few handful of apps.
But maybe it's enough to check the app once and then assume it continues to work until someone files a bug. That's at least better than never checking the apps.
