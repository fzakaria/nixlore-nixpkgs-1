From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: allow configuration of the system to eval attrpaths on
Date: Sat, 17 May 2025 17:49:07 +0000
Message-ID: <408047.c2888511868@nixpkgs.nixlore.dev>
In-Reply-To: <408047@nixpkgs.nixlore.dev>
References: <408047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408047#issuecomment-2888511868
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the eval summary is this:

```
Package: added 131, removed 0, changed 0, Rebuild: linux 128, darwin 67
```

This exactly proves our point - we get additionally evaluated attrpaths.

Since this was written by @winterqt and reviewed by me in the other PR already, I will merge this.
