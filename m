From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: modernize Python package pytest flags and move away from `pytestFlagsArray`
Date: Fri, 18 Jul 2025 16:40:28 +0000
Message-ID: <424782.c3090036403@nixpkgs.nixlore.dev>
In-Reply-To: <424782@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782#issuecomment-3090036403
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's called like this:

```
pytest flags: -m pytest -m not\ \(needs_internet\)
```

Before it was called like this:

```
pytest flags: -m pytest -m not\ needs_internet
```

I think the parentheses are breaking this.
