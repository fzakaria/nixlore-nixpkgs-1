From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop uses of `libsoup_2_4` where possible
Date: Wed, 23 Apr 2025 13:51:22 +0000
Message-ID: <398783.c2824380066@nixpkgs.nixlore.dev>
In-Reply-To: <398783@nixpkgs.nixlore.dev>
References: <398783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398783#issuecomment-2824380066
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to see what actually brings `libsoup_2_4` to closure of `libsoup_3` based programs (and vice versa). Then I would sort the offenders by number of packages affected and perform similar analysis like https://github.com/NixOS/nixpkgs/pull/398783#issuecomment-2824217426, and then remove them from the graph. We already know that [gst-plugins-bad](https://github.com/NixOS/nixpkgs/pull/383092#issuecomment-2800115326) is only problematic with webrtc use, which we can probably ignore as rare too.

But I probably will not have much time to look into this this week.
