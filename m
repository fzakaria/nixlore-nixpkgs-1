From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: fix dynamically linked error in copilot-language-server derivation
Date: Fri, 21 Mar 2025 12:58:31 +0000
Message-ID: <391748.c2743293879@nixpkgs.nixlore.dev>
In-Reply-To: <391748@nixpkgs.nixlore.dev>
References: <391748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748#issuecomment-2743293879
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I try to run the binary with your changes, I get the syntax error you mentioned above:
```log
pkg/prelude/bootstrap.js:1
��s


SyntaxError: Invalid or unexpected token
    at new Script (node:vm:102:7)
    at readPrelude (node:internal/bootstrap/pkg:29:13)
    at node:internal/bootstrap/pkg:36:18
    at node:internal/bootstrap/pkg:43:4
    at node:internal/bootstrap/pkg:44:2

Node.js v18.5.0
```
