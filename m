From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.27.5 -> 1.30.1
Date: Thu, 25 Apr 2024 02:26:16 +0000
Message-ID: <306529.c2076205804@nixpkgs.nixlore.dev>
In-Reply-To: <306529@nixpkgs.nixlore.dev>
References: <306529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306529#issuecomment-2076205804
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consul can be configured to ignore the version restriction, which means it's possibly ok unless something has been removed that is relied on. I'll test this PR on one of my nodes and see if 1.30.1 is ok before we dive into maintaining multiple versions.
