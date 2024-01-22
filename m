From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: 1.10.16 -> 1.11.3
Date: Mon, 22 Jan 2024 05:11:06 +0000
Message-ID: <282235.c1903269154@nixpkgs.nixlore.dev>
In-Reply-To: <282235@nixpkgs.nixlore.dev>
References: <282235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282235#issuecomment-1903269154
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor I read that they finished the turbo migration to rust on the Vercel blog https://turbo.build/blog/turbo-1-11-0
I think this means we can remove the go related code, at least build seems to work for me. Here is my branch, please let me know if anything is broken for you:
https://github.com/dlip/nixpkgs/tree/turbo-update-1_11_3
