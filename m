From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 1.4.2 -> 1.5.1
Date: Thu, 12 Jun 2025 07:10:59 +0000
Message-ID: <415552.c2965394312@nixpkgs.nixlore.dev>
In-Reply-To: <415552@nixpkgs.nixlore.dev>
References: <415552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415552#issuecomment-2965394312
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failed on aarch64-darwin: https://github.com/NixOS/nixpkgs/pull/415552/checks?check_run_id=43804710768
```
       > --- FAIL: TestGraphQLParseSchemaAlloc (0.00s)
       >     --- FAIL: TestGraphQLParseSchemaAlloc/default_schema (0.00s)
       >         graphql_test.go:906: Parsing schema 'default schema' expected alloc < 1048576, got 18446744073707595320
```
Doesn't look like something we are responsible for, might be caused by to much going on on the runner?
