From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Tue, 08 Oct 2024 06:40:59 +0000
Message-ID: <326623.c2398976995@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#issuecomment-2398976995
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your support from the upstream side of this PR and the details about _dev versioning :)

@JarvisCraft A pure pleasure to help out!

> For now I've decided to stick to the defaults given the currently packaged openvpn3 relies on them and that I've sees some non-trivial occurrences of the fixes openvpn in the upstream. So I guess user/group customization may come as a separate PR not to overcomplicate this one.

Sounds good!  Currently I have lots of urgent matters to dive into (fixing lots of DNS related issues in `openvpn3-service-netcfg`, especially in regards to split DNS with `systemd-resolved` and other stability fixes).  But if patches fixing stuff arrives (no matter where in the code), I'll sure review them and merge them as soon as I get a chance!
