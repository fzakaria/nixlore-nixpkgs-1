From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxsuite: ctestCheckHook + disable failing one
Date: Wed, 18 Jun 2025 09:21:31 +0000
Message-ID: <417664.c2983383659@nixpkgs.nixlore.dev>
In-Reply-To: <417664@nixpkgs.nixlore.dev>
References: <417664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417664#issuecomment-2983383659
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
proxsuite> +++ cat /build/.ctest-excluded-tests
proxsuite> ProxQP::dense:
proxsuite> test
proxsuite> primal
proxsuite> infeasibility
proxsuite> solving
proxsuite> sparse
proxsuite> maros
proxsuite> meszaros
proxsuite> using
proxsuite> the
proxsuite> API
```

Ok, that is an issue with ctestCheckHook and spaces
