From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 18:49:52 +0000
Message-ID: <299257.r1961413241@nixpkgs.nixlore.dev>
In-Reply-To: <299257@nixpkgs.nixlore.dev>
References: <299257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299257#pullrequestreview-1961413241
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good!

I'm not sure if you are aware of #293498, the packaging process should be way easier after merging. I suggest keep track with #293498 and change the current `stdenvNoCC.mkDerivation` approach to `darwin.installBinaryPackage` after it merges.
