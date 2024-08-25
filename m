From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Sun, 25 Aug 2024 14:31:21 +0000
Message-ID: <334680.c2308874509@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-2308874509
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can we nest records? something like this?

```
settings = record {
  fields {
    bar = int
  }
  optionalFields {
    foo = record {
      fields {
        a = int
        b = ...
      }
    }
  }
}
```
