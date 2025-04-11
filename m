From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 19.2.1 -> 19.2.2
Date: Fri, 11 Apr 2025 16:18:19 +0000
Message-ID: <397849.r2760881804@nixpkgs.nixlore.dev>
In-Reply-To: <397849@nixpkgs.nixlore.dev>
References: <397849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397849#pullrequestreview-2760881804
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm

The change works fine on my 24.11 cluster and the diff is effectively just a single hotfix so this should translate well onto *master* as long as it builds there (which you already confirmed).

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>
