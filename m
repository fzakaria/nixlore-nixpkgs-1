From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoarder: don't set phases, don't overwrite fixupPhase, minor cleanups
Date: Fri, 11 Apr 2025 07:49:36 +0000
Message-ID: <397826.r2759433080@nixpkgs.nixlore.dev>
In-Reply-To: <397826@nixpkgs.nixlore.dev>
References: <397826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397826#pullrequestreview-2759433080
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fixup phase takes unusally long for me, it's half the build time
```console
hoarder> fixupPhase completed in 9 minutes 51 seconds
```

There are 136k files taking up 1.7G space
