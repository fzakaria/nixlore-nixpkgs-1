From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't preserve ownership information in `defaultUnpack` hook
Date: Sun, 01 Dec 2024 14:47:33 +0000
Message-ID: <359873.c2509800589@nixpkgs.nixlore.dev>
In-Reply-To: <359873@nixpkgs.nixlore.dev>
References: <359873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359873#issuecomment-2509800589
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't seem to fix my use case :(. I'll try to find solace in that it has helped others

It's on staging, so unless you're trying absolute bleeding edge stuff, you won't have it yet.

Other things to try are to pcap the traffic between your client and the <del>ceph</del> NFS server and see where the error is being returned.
