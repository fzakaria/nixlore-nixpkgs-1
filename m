From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package readd request: Logseq
Date: Wed, 12 Mar 2025 21:47:14 +0000
Message-ID: <389011.c2719206282@nixpkgs.nixlore.dev>
In-Reply-To: <389011@nixpkgs.nixlore.dev>
References: <389011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389011#issuecomment-2719206282
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a lot of struggle, I got it building from source: https://github.com/NixOS/nixpkgs/pull/389363

It's not perfect, but it seems to work.
I haven't readded the `LOCAL_GIT_DIRECTORY` thing to the wrapper. I assume it won't work without it. Is this true?

Testing would be appreciated.

Haven't tested if it builds on darwin or not.
(I expect it to fail at the `electron-forge package` step due to signing/notarization, but it's just a guess)
