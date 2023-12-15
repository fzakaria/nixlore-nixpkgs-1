From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Fri, 15 Dec 2023 09:15:31 +0000
Message-ID: <273220.c1857537954@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1857537954
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Let's just drop users without githubId than. Without this information they won't get pings on pull requests anyway, so this information is not very useful. Those extra eval checks hopefully don't take too long to implement.
