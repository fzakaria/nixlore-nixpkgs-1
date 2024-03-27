From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: 3.5.0->3.5.1
Date: Wed, 27 Mar 2024 09:39:50 +0000
Message-ID: <297234.c2022321847@nixpkgs.nixlore.dev>
In-Reply-To: <297234@nixpkgs.nixlore.dev>
References: <297234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297234#issuecomment-2022321847
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I suggest to revert the changes in this PR if you wish.

For the records I proposed the removal of spark_3_3 because:
* it is no more proposed for download on the download page of the upstream project, it does not seem fair for us, as a downstream distributor, to still propose it (it can leads to bug reports upstream on a version that is no more supported so it can be an extra load for the upstream project)
* it should have been dropped before the release of 23.11 because the support range of spark_3_3 does not overlap the support range of 23.11
* the release of 24.05 is not that far away
