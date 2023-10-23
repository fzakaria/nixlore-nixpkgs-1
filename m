From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler: fix rocprof and rocprofv2
Date: Mon, 23 Oct 2023 20:39:40 +0000
Message-ID: <262798.c1775984285@nixpkgs.nixlore.dev>
In-Reply-To: <262798@nixpkgs.nixlore.dev>
References: <262798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262798#issuecomment-1775984285
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these seem to be marked executable:

```
results/rocmPackages.rocprofiler/libexec/rocprofiler/counters/basic_counters.xml
results/rocmPackages.rocprofiler/libexec/rocprofiler/counters/derived_counters.xml
```
