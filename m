From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Thu, 18 Jan 2024 22:05:01 +0000
Message-ID: <281858.c1899295722@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899295722
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that this will help connect in conveniently if the `networking = ...` is commented out; but of course the test requires that networking setup.
