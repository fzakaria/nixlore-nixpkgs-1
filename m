From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unblob: 25.1.8 -> 25.4.14
Date: Thu, 24 Apr 2025 08:53:49 +0000
Message-ID: <401146.c2826858699@nixpkgs.nixlore.dev>
In-Reply-To: <401146@nixpkgs.nixlore.dev>
References: <401146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401146#issuecomment-2826858699
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix the following build failure on current `master`
```
       > Checking runtime dependencies for unblob-25.1.8-py3-none-any.whl
       >   - rich<14.0.0,>=13.3.5 not satisfied by version 14.0.0
```
