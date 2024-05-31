From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-23.11] Revert mastodon: 4.2.8 -> 4.2.9
Date: Fri, 31 May 2024 12:20:53 +0000
Message-ID: <316109.r2090704998@nixpkgs.nixlore.dev>
In-Reply-To: <316109@nixpkgs.nixlore.dev>
References: <316109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316109#pullrequestreview-2090704998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Wait, I should read the title completely. We probably need to bite in the sour apple here. 

All subsequent CVE will be rated with the rate limit in mind and that you cannot spoof client IPs. Without that a vulnerability on the same endpoint could be explorable by brute force which on the official version wouldn't be easily possible.

Also the next security update will build on top of that and carrying self cooked patches especially in messy ruby is also a bad solution. 

Better to break this now than later.
