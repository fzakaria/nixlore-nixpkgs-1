From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: 5.6.0 -> 5.6.1
Date: Fri, 26 Apr 2024 22:21:55 +0000
Message-ID: <305112.c2080188428@nixpkgs.nixlore.dev>
In-Reply-To: <305112@nixpkgs.nixlore.dev>
References: <305112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305112#issuecomment-2080188428
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the information winter on discourse provided it sounds like due to the license set in the derivation, `unfree`, it isn't actually cached and redistributed anyways. Hopefully that means we can move forward on [#298259](https://github.com/NixOS/nixpkgs/pull/298259)
