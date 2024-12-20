From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper, bintools-wrapper: Improve hooks that run before invocation
Date: Fri, 20 Dec 2024 23:58:11 +0000
Message-ID: <366960.c2557894969@nixpkgs.nixlore.dev>
In-Reply-To: <366960@nixpkgs.nixlore.dev>
References: <366960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366960#issuecomment-2557894969
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @Ericson2314 in case you have any opinions. I have not yet had a chance to use these, but I have use cases for them for experimentation and development. I hope they are obvious source modifications. Being able to directly influence extraBefore and extraAfter in particular after all other processing is a useful capability.
