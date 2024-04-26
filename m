From: "ivan-asdf" <ivan-asdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: redisinsight
Date: Fri, 26 Apr 2024 00:03:33 +0000
Message-ID: <306879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306879
X-GitHub-Login: ivan-asdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-shell -p redisinsight

### Build log
Multiple of these errors
```
throw new Error("Module build failed (from ./node_modules/css-loader/dist/cjs.js):
\nError: PostCSS received undefined instead of CSS string\n    
at new Input (/build/source/node_modules/postcss/lib/input.js:24:13)\n    
at parse (/build/source/node_modules/postcss/lib/parse.j>  
```
Full log - https://gist.github.com/ivan-asdf/c5b0ffc5f2b5bf92d4fbec1e6442b2ef
### Additional context

Add any other context about the problem here.

### Notify maintainers
@gmemstr‎

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`                                                                                                               
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240421.6143fc5`                                                                 
 - multi-user?: `yes`                                                                                                                     
 - sandbox: `yes`                                                                                                                         
 - version: `nix-env (Nix) 2.18.2`                                                                                                        
 - nixpkgs: `/nix/store/cc0ribc27c349w1v2anrby7z8kigy5pq-source` 
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306879
