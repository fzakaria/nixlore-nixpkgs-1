From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: init at 2.18.0
Date: Thu, 05 Dec 2024 01:32:18 +0000
Message-ID: <358030.c2518894290@nixpkgs.nixlore.dev>
In-Reply-To: <358030@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030#issuecomment-2518894290
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's causing the build failure - it built when I ran it, but I didn't try any `nixpkgs` specific tests. Is there a better way to interpret the build failures? Because I'm not sure what the one in the `ofborg-eval` check is telling me.

```
trace: evaluation warning: The deprecated `type.functor.wrapped` attribute of the option `mergedLazyLazy` is accessed, use `type.nestedTypes.elemType` instead.
```

I haven't touched anything that would use any of those, at least any more than any other `buildNpmPackage` package would do.

Could this be somehow caused by lack of compatibility with some platform? Should I re-push with a more limited subset of the platforms?
