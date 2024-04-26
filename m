From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.0.0 -> 2.2.2
Date: Fri, 26 Apr 2024 06:24:56 +0000
Message-ID: <302427.c2078710943@nixpkgs.nixlore.dev>
In-Reply-To: <302427@nixpkgs.nixlore.dev>
References: <302427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302427#issuecomment-2078710943
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox @pbsds 

Probably `platforms` should be updated like this PR.

```nix
    platforms = with platforms; [
      "aarch64-darwin"
      "x86_64-darwin" "x86_64-linux"
    ];
```

https://github.com/pinpox/nixpkgs/pull/2/files#diff-3a9f32ef2e590562647c6c78cd8af994c4ef85795f4ef1744e5d43069bdc3155R102-R105
