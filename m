From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: use new cargo fetcher
Date: Mon, 18 Nov 2024 14:52:58 +0000
Message-ID: <356862.c2483283842@nixpkgs.nixlore.dev>
In-Reply-To: <356862@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862#issuecomment-2483283842
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately more concurrent jobs will just seen as a bot spam by GitHub and other servers, so the requests will error out (403).

This was the motivation behind https://github.com/NixOS/nixpkgs/pull/356539/commits/9fd5a8d09d881c23f056d4573ca8be8675b1b303 as Ofborg wasn't able to fetch the git dependencies properly hitting 403.
