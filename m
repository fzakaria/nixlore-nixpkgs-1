From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] nixos/nebula: 1.7.2 -> 1.8.0
Date: Thu, 14 Dec 2023 02:38:58 +0000
Message-ID: <274114.r1780850320@nixpkgs.nixlore.dev>
In-Reply-To: <274114@nixpkgs.nixlore.dev>
References: <274114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274114#pullrequestreview-1780850320
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I wonder how many people will get bit by Nebula only coming up after the tunnel is up because they depended on that behavior somehow (the previous behavior was the process coming up).

Is there a way to make sure something is done before the tunnel is up before this PR in the stable release?  If not, I do not think the breaking change you mention is worth considering.

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
