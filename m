From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanopb: Fix self-inclusive src
Date: Fri, 14 Jun 2024 20:36:08 +0000
Message-ID: <315684.r2119250276@nixpkgs.nixlore.dev>
In-Reply-To: <315684@nixpkgs.nixlore.dev>
References: <315684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315684#pullrequestreview-2119250276
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Only in /nix/store/m7gli2lsr3niqzmr98wrx3cnik6bzwvi-test-message-with-annotations: default.nix
Only in /nix/store/h20vrxjjcjnig9s55rxbkpnd2458zys9-test-message-with-options: default.nix
Only in /nix/store/v7cz8jwf7qk7pxly0c1m92lx4pryihcy-test-simple-proto2: default.nix
Only in /nix/store/lk2apwq92iv9gys6iyc7d815nsc04cyl-test-simple-proto3: default.nix
```

I wrote a small script to [test-what-the-difference-is.sh.txt](https://github.com/user-attachments/files/15843539/test-what-the-difference-is.sh.txt)

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
