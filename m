From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.gql: 3.4.1 -> 3.6.0b0
Date: Sun, 14 Jan 2024 09:10:49 +0000
Message-ID: <279783.c1890893388@nixpkgs.nixlore.dev>
In-Reply-To: <279783@nixpkgs.nixlore.dev>
References: <279783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279783#issuecomment-1890893388
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that this PR should be reverted as a `graphql-core` update will cause a lot of build failures at the moment.
