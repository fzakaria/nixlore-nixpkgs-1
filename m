From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: refactor dependencies more
Date: Sat, 03 May 2025 00:19:35 +0000
Message-ID: <403707.c2848308047@nixpkgs.nixlore.dev>
In-Reply-To: <403707@nixpkgs.nixlore.dev>
References: <403707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403707#issuecomment-2848308047
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spent more time than I expected on this... went through and reorganized and classified dependencies according to upstream... then removed everything else. Then added back dependencies in the group that required them to clean up the logs in the build output. I added comments indicated which dependency says it 'required' the dependency added. I don't feel like testing all permutations atm, so I was more conservative in leaving those in, for now.
