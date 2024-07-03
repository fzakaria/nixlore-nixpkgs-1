From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Wed, 03 Jul 2024 10:55:49 +0000
Message-ID: <322641.c2205790217@nixpkgs.nixlore.dev>
In-Reply-To: <322641@nixpkgs.nixlore.dev>
References: <322641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322641#issuecomment-2205790217
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This also works, maybe the best compromise? Do you have a preference?~~
```
currVer=$(head -n1 <(xcodebuild -version))
```
Edit: This masks errors of `xcodebuild` just like the `|| true` does. So this is not a solution.
