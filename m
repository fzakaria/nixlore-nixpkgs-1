From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Sat, 29 Mar 2025 20:06:40 +0000
Message-ID: <394012.c2764224833@nixpkgs.nixlore.dev>
In-Reply-To: <394012@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#issuecomment-2764224833
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that deprecating `useFetchCargoVendor = true;` entirely is kinda separate, right? But yes, the timeline sounds about right to me, since by 25.11’s release, 24.11 will be unsupported, so just removing the setting will be a valid way to fix the warning on all supported branches.

Is there anything you’d like to see in the PR message that isn’t in the release notes, or can I just copy those in?
