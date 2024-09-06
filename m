From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: 0.10.1 -> 0.11.0
Date: Fri, 06 Sep 2024 21:20:53 +0000
Message-ID: <340142.r2287176119@nixpkgs.nixlore.dev>
In-Reply-To: <340142@nixpkgs.nixlore.dev>
References: <340142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340142#pullrequestreview-2287176119
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Unfortunately the fish completions seem to be broken:

```fish
.cache/nixpkgs-review/pr-340142 ❄️ >>> source ./results/lutgen/share/fish/vendor_completions.d/lutgen.fish 
fish: Unknown command: --bpaf-complete-rev=9
./results/lutgen/share/fish/vendor_completions.d/lutgen.fish (line 1): 
 $tmpline | psub 
 ^~~~~~~^
in command substitution
	called on line 6 of file ./results/lutgen/share/fish/vendor_completions.d/lutgen.fish
from sourcing file ./results/lutgen/share/fish/vendor_completions.d/lutgen.fish
./results/lutgen/share/fish/vendor_completions.d/lutgen.fish (line 6): Unknown command
source ( $tmpline | psub )
       ^~~~~~~~~~~~~~~~~~^
from sourcing file ./results/lutgen/share/fish/vendor_completions.d/lutgen.fish
```
