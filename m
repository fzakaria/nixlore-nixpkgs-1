From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryninja-free: 5.0.7486 -> 5.0.7648
Date: Sun, 13 Jul 2025 01:05:29 +0000
Message-ID: <424453.c3066312218@nixpkgs.nixlore.dev>
In-Reply-To: <424453@nixpkgs.nixlore.dev>
References: <424453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424453#issuecomment-3066312218
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with the conventions around this type of licensing -- is `requireFile` really necessary on top of the unfree license? The file is only downloaded during the build process, which only happens if the user accepts the unfree liccense, no? It would be really nice to build this package automatically if possible, I have projects that depend on this. 

Other than that LGTM if CI is green
