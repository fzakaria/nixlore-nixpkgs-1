From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpdk: apply patch for CVE-2024-11614
Date: Fri, 20 Dec 2024 10:21:11 +0000
Message-ID: <366259.c2556702962@nixpkgs.nixlore.dev>
In-Reply-To: <366259@nixpkgs.nixlore.dev>
References: <366259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366259#issuecomment-2556702962
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this fix is meant to address an issue in openvswitch, we would just break openvswitch support by merging this :)
Is the 24.07 branch still maintained? Maybe we can cherry-pick for now and than take the time to properly update all dependent packages.
Not doing any DPDK stuff these days unfortunately.
