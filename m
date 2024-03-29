From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstyle: init at 0.11.5
Date: Fri, 29 Mar 2024 09:21:09 +0000
Message-ID: <299932.c2026934101@nixpkgs.nixlore.dev>
In-Reply-To: <299932@nixpkgs.nixlore.dev>
References: <299932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299932#issuecomment-2026934101
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just have this while compiling:

```
typstyle>    Compiling xattr v1.3.1
typstyle> warning: typstyle@0.11.5: could not find repository at '/build/source'; class=Repository (6); code=NotFound (-3)
typstyle> warning: typstyle@0.11.5: VERGEN_GIT_DESCRIBE set to default
typstyle> warning: typstyle@0.11.5: VERGEN_GIT_SHA set to default
typstyle>    Compiling wasm-bindgen v0.2.92
```

Maybe there's a way to specify the version when compiling ?

```
❯ typstyle --version
typstyle 
Build Timestamp:     1980-01-01T00:00:00.000000000Z
Build Git Describe:  VERGEN_IDEMPOTENT_OUTPUT
Commit SHA:          VERGEN_IDEMPOTENT_OUTPUT
Commit Date:         None
Commit Branch:       None
Cargo Target Triple: x86_64-unknown-linux-gnu
```
