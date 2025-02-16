From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisper-cpp: 1.7.2 -> 1.7.5
Date: Sun, 16 Feb 2025 08:10:01 +0000
Message-ID: <382394.c2661310719@nixpkgs.nixlore.dev>
In-Reply-To: <382394@nixpkgs.nixlore.dev>
References: <382394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382394#issuecomment-2661310719
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try removing
```
      (cmakeBool "WHISPER_BUILD_EXAMPLES" true)
```

I bisected the issue to https://github.com/ggerganov/whisper.cpp/commit/746bf2596f65465a74d6d65fa4d1b5dd9c6cd27c but that commit is Tolstoy-esque.
