From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22 on darwin
Date: Tue, 29 Oct 2024 08:47:31 +0000
Message-ID: <350410.c2443595174@nixpkgs.nixlore.dev>
In-Reply-To: <350410@nixpkgs.nixlore.dev>
References: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410#issuecomment-2443595174
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

````
not ok 3714 parallel/test-tick-processor-arguments
  ---
  duration_ms: 120047.76700
  severity: fail
  exitcode: -15
  stack: |-
    timeout
  ...
````


Is this test consistently failing for you? It looks like a flake to me
