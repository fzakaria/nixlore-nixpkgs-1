From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 20:01:38 +0000
Message-ID: <388749.c2711689210@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711689210
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [4156c9d](https://github.com/NixOS/nixpkgs/commit/4156c9df4c89ae1e37df128c072276f97c92293f) breaks user's ability to modify the `EUNOMIA_HOME` and otherwise is no different from the current behaviour
> 
> `--prefix` allows override by outer environment, I think that might be the reason it behaves differently in your local environment before.

`EUNOMIA_HOME` is expected to be a path and not `:`-separated array of paths
