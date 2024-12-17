From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: add `hostPkgs`
Date: Tue, 17 Dec 2024 13:14:11 +0000
Message-ID: <352946.c2548430978@nixpkgs.nixlore.dev>
In-Reply-To: <352946@nixpkgs.nixlore.dev>
References: <352946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352946#issuecomment-2548430978
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and built the logic to go back to 9p for Darwin, @Mic92 what do you think?

Would it make sense to add a test for e.g. evaluating and or building  `runInLinuxVM hello` on Darwin? Where could such a test be added?
