From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Fri, 29 Aug 2025 18:55:26 +0000
Message-ID: <419487.r3169679387@nixpkgs.nixlore.dev>
In-Reply-To: <419487@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#pullrequestreview-3169679387
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming back to re-review now that I have "commit bit".

I'm still not _intimately_ familiar with this part of NixOS, or at all familiar with timekpr. But the diff SGTM and I'm confident merging provided you're willing to maintain it.

I would like to see an explicit maintainer for the new NixOS module, though. So that we know who to ping if there are issues, or who should review if changes are proposed. Assuming no one highlights any other blockers, this is the **only thing blocking** merge for me.

It'd also be _nice_ to see the systemd unit file from upstream replaced by a more idiomatic NixOS definition (under `systemd.services.timekpr`), as per https://github.com/NixOS/nixpkgs/pull/419487/files#r2180493014. However I see that as "nice to have", not as a blocking issue.

I haven't seen any concrete objections posted to the [thread](https://github.com/NixOS/nixpkgs/pull/419487/files#r2163255020) discussing the unit running as root. The consensus seems to be it's necessary in this instance. I think the discussion has been open long enough that it shouldn't block merging, even without a definitive answer.
