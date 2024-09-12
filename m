From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: timescaledb 2.14.2
Date: Thu, 12 Sep 2024 16:46:32 +0000
Message-ID: <341408.c2346783625@nixpkgs.nixlore.dev>
In-Reply-To: <341408@nixpkgs.nixlore.dev>
References: <341408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341408#issuecomment-2346783625
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I hope it's ok to tag you)

Given the following output....

```
       > CMake Error at CMakeLists.txt:334 (message):
       >   Could not parse PostgreSQL version The real pg_config can be found in the
       >   -dev output.
```

... yes, because I introduced that error message.

Will look into what happens there.
