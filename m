From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndpi: 4.10 -> 4.12
Date: Sat, 22 Mar 2025 18:18:29 +0000
Message-ID: <381339.c2745397738@nixpkgs.nixlore.dev>
In-Reply-To: <381339@nixpkgs.nixlore.dev>
References: <381339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381339#issuecomment-2745397738
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol: Please look at the build report before merging. This update had only one effect in nixpkgs: it broke ntopng. (There are no other users of ndpi.)
