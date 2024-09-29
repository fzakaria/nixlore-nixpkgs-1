From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] duckdb: 1.0.0 -> 1.1.1
Date: Sun, 29 Sep 2024 11:53:22 +0000
Message-ID: <341169.c2381326947@nixpkgs.nixlore.dev>
In-Reply-To: <341169@nixpkgs.nixlore.dev>
References: <341169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341169#issuecomment-2381326947
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk If you run `nixpkgs-review` with `--build-args='--max-jobs=1'` then you should avoid running out of memory (and avoid the process dying).

I can also adjust the `ibis-framework` tests to not run in parallel, which when coupled with its engines executing queries in parallel **and** other derivations being built in parallel is likely responsible for running out of memory 😅
