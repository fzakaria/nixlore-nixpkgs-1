From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Mon, 31 Mar 2025 08:45:28 +0000
Message-ID: <389363.c2765554270@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2765554270
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@t4ccer's relevant error should be:

```
$ parcel build ./src/amplify.ts --no-source-maps
       > Error: No native build was found for platform=linux arch=arm64 runtime=node abi=127 uv=1 armv=8 libc=glibc node=22.14.0
```

I guess yarn needs a different `yarnOfflineCacheAmplify` for each target?
