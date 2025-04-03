From: "davidesantangelo" <davidesantangelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: init at 0.3.4
Date: Thu, 03 Apr 2025 09:43:48 +0000
Message-ID: <392965.c2775112522@nixpkgs.nixlore.dev>
In-Reply-To: <392965@nixpkgs.nixlore.dev>
References: <392965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392965#issuecomment-2775112522
X-GitHub-Login: davidesantangelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Version 0.3.4 passes tests and seems to work fine. Match printing (or tracking?) is a little slow but not too bad.
> 
> ```
> $ seq 1 100000 > /tmp/x; pat=1; LANG= time krep $pat /tmp/x | wc -l; LANG= time rg $pat /tmp/x | wc -l
> Warning: Line printing forces single-threaded mode (-t ignored).
> 1.94user 0.00system 0:01.95elapsed 99%CPU (0avgtext+0avgdata 3328maxresident)k
> 0inputs+0outputs (0major+400minor)pagefaults 0swaps
> 40963
> 0.00user 0.00system 0:00.00elapsed 80%CPU (0avgtext+0avgdata 6656maxresident)k
> 0inputs+0outputs (0major+698minor)pagefaults 0swaps
> 40952
> ```

yes I am working to improve speed on all architectures. Thanks!
