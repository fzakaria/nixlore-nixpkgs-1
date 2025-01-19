From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: 2.5.1 -> 3.0.0
Date: Sun, 19 Jan 2025 16:39:43 +0000
Message-ID: <375052.c2600935872@nixpkgs.nixlore.dev>
In-Reply-To: <375052@nixpkgs.nixlore.dev>
References: <375052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375052#issuecomment-2600935872
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't yet investigated, but from a cursory reading of the changelog and [3.x migration guide](https://github.com/f3d-app/f3d/issues/1925) it looks like the `f3d`/`f3d_egl` packages might not be needed any more, e.g.

```
No headless binary release anymore

There is no headless binary anymore, just use the standard binary with the --rendering-backend CLI option, eg:
--rendering-backend=egl.
```
