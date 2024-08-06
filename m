From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] casadi: init at 3.6.6
Date: Tue, 06 Aug 2024 14:53:00 +0000
Message-ID: <331343.c2271492087@nixpkgs.nixlore.dev>
In-Reply-To: <331343@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343#issuecomment-2271492087
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My goal here is to get casadi working on pinocchio. It seems that is fine, at least on x86_64-linux with `example-py-casadi-quadrotor-ocp`  which use casadi + ipopt + mumps from python:
```
pinocchio> EXIT: Optimal Solution Found.
pinocchio>       solver  :   t_proc      (avg)   t_wall      (avg)    n_eval
pinocchio>        nlp_f  | 103.75ms (  6.92ms)   4.73ms (315.28us)        15
pinocchio>        nlp_g  |  78.18ms (  5.21ms)   8.84ms (589.47us)        15
pinocchio>   nlp_grad_f  | 216.33ms ( 14.42ms)  12.38ms (825.32us)        15
pinocchio>    nlp_jac_g  |   2.40 s (160.20ms) 148.40ms (  9.89ms)        15
pinocchio>        total  | 300.93 s (300.93 s)  15.22 s ( 15.22 s)         1
```

I'll check what darwin says now.
