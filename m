From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdiscid: 0.6.4 -> 0.6.5
Date: Thu, 22 May 2025 10:54:02 +0000
Message-ID: <409699.c2900782502@nixpkgs.nixlore.dev>
In-Reply-To: <409699@nixpkgs.nixlore.dev>
References: <409699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409699#issuecomment-2900782502
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` fails on this PR with
```
Error: detected mismatched Qt dependencies:
    /nix/store/c036pc32vbgiwr1lqfhkcd0i7yd2jhad-qtbase-5.15.16-dev
    /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0
```
when building the review shell, but all dependents themselves build successfully (on x86_64-linux).
