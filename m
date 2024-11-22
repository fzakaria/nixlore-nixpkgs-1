From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: fix gsutil
Date: Fri, 22 Nov 2024 23:02:28 +0000
Message-ID: <358015.c2495060721@nixpkgs.nixlore.dev>
In-Reply-To: <358015@nixpkgs.nixlore.dev>
References: <358015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358015#issuecomment-2495060721
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extra is only relative to the closure in question, eg a non-python closure that doesn't require any other package that depends on python wouldn't install an extra python (it would have a single python version installed) or closures that otherwise already have python311 would similarly not increase the closure size by one python.

As mentioned, due to being asked to review this PR, I have a preference for the version pinning over embedding a patch in nixpkgs but don't oppose this.

Decision wise it isn't my say at this point regardless.

```
maintainers = with maintainers; [ iammrinal0 marcusramberg pradyuman stephenmw zimbatm ];
```

since you are a maintainer feel free to merge (or request me to merge) as is.
