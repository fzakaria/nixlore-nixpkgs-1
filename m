From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimobiledevice: 1.3.0-date=2023-04-30 -> 1.3.0-unstable-2024-05-20, libimobiledevice-glue: 1.2.0 -> 1.3.0
Date: Wed, 19 Jun 2024 16:34:52 +0000
Message-ID: <320999.c2179099812@nixpkgs.nixlore.dev>
In-Reply-To: <320999@nixpkgs.nixlore.dev>
References: <320999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320999#issuecomment-2179099812
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that update script is working for both packages. You no longer have to do manual updates. But just review the bot updates. I suggest you to **optionally** add yourself as a maintainer of package for getting notified when an update is available. Such that, you can approve those upgrades and have package made available to you sooner.

If you add yourself as a maintainer in a different commit, you can `git revert` that commit directly when you no longer want to be maintainer.
