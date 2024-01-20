From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: meilisearch@1.6.0 on x86_64-darwin
Date: Sat, 20 Jan 2024 11:25:53 +0000
Message-ID: <282283.c1902070391@nixpkgs.nixlore.dev>
In-Reply-To: <282283@nixpkgs.nixlore.dev>
References: <282283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282283#issuecomment-1902070391
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, thank you for taking the time to file an issue!
I personally don't use meilisearch on darwin, and I remember there were originally some problems in making it work. So this might need a bit of tinkering to make sure it works.
The fix for the problem you are detailing is adding SystemConfiguration to the build input, (just like Security is added in the nix expression line 43). Are you interested in trying to contribute a solution ? I'm asking because I think that first fix might uncover other problems and I'm a little short on time at the moment. (happy to review and help merge a PR if you are inclined though).
