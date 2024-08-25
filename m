From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: 24.8.5 -> 24.8.6
Date: Sun, 25 Aug 2024 00:29:25 +0000
Message-ID: <336920.c2308589411@nixpkgs.nixlore.dev>
In-Reply-To: <336920@nixpkgs.nixlore.dev>
References: <336920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336920#issuecomment-2308589411
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is the difference between these two platforms. Maybe cmake is interpreting `;` as a field separator?
```
aarch64: Botan2_LDFLAGS_OTHER -fstack-protector;-pthread
x64_64:  Botan2_LDFLAGS_OTHER -fstack-protector;-m64;-pthread
```
