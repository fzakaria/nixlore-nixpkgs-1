From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: folly 2024.11.18 (and therefore watchman) stopped compiling on darwin
Date: Fri, 27 Dec 2024 10:36:43 +0000
Message-ID: <368501.c2563564639@nixpkgs.nixlore.dev>
In-Reply-To: <368501@nixpkgs.nixlore.dev>
References: <368501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368501#issuecomment-2563564639
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to get master to build can disable tests as it is just the test not compiling which is causing the build to fail.

```
folly.overrideAttrs { doCheck = false; }
```
