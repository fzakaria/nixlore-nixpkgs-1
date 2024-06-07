From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.29.3 -> 3.29.6
Date: Fri, 07 Jun 2024 04:22:02 +0000
Message-ID: <317127.c2153898704@nixpkgs.nixlore.dev>
In-Reply-To: <317127@nixpkgs.nixlore.dev>
References: <317127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317127#issuecomment-2153898704
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres, happy to report that `castxml` built successfully from this PR branch on `aarch64-darwin`:

```sh
% ./result/bin/castxml --version
castxml version 0.6.6

CastXML project maintained and supported by Kitware (kitware.com).

clang version 16.0.6
Target: aarch64-apple-darwin23.5.0
Thread model: posix
InstalledDir:
```

💁 Please note that the following message appeared during the build:
```
bad JSON log message from builder: [json.exception.parse_error.101] parse error at line 1, column 3: syntax error while parsing object key - unexpected end of input; expected string literal
```

If there's any other package you'd like me to build on darwin or test to run with castxml do let me know.
