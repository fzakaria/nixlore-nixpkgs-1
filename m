From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.tensorflow-datasets: 4.9.7 -> 4.9.8
Date: Wed, 23 Apr 2025 17:02:24 +0000
Message-ID: <376040.c2824962301@nixpkgs.nixlore.dev>
In-Reply-To: <376040@nixpkgs.nixlore.dev>
References: <376040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376040#issuecomment-2824962301
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peeking at https://github.com/mlcommons/croissant/pull/835, It looks like this now needs to be a list. This is fixed in https://github.com/tensorflow/datasets/commit/92cbcff725a1036569a515cc3356aa8480740451.
