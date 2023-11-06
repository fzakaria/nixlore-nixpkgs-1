From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.mhcflurry: 2.0.6 -> 2.1.0
Date: Mon, 06 Nov 2023 21:44:49 +0000
Message-ID: <265915.c1796597449@nixpkgs.nixlore.dev>
In-Reply-To: <265915@nixpkgs.nixlore.dev>
References: <265915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265915#issuecomment-1796597449
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: We should be able to remove
```
  pythonRemoveDeps = [
    # See https://github.com/openvax/mhcflurry/issues/216.
    "np-utils"
  ];
```
in this version bump
