From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinnia: fix compilation on darwin, update sourceRoot logic
Date: Tue, 13 May 2025 21:19:54 +0000
Message-ID: <406280.c2877976123@nixpkgs.nixlore.dev>
In-Reply-To: <406280@nixpkgs.nixlore.dev>
References: <406280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406280#issuecomment-2877976123
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 12 x86_64 I get configure failing to be able to produce executables because

```
error: invalid argument '-std=c++14' not allowed with 'C'
```

its test programs being c, not c++. People tend to just use the `env.CXXFLAGS` for this instead.
