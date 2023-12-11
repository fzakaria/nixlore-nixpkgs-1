From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strelka: add aarch64-linux support
Date: Mon, 11 Dec 2023 04:02:12 +0000
Message-ID: <273382.c1849288416@nixpkgs.nixlore.dev>
In-Reply-To: <273382@nixpkgs.nixlore.dev>
References: <273382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273382#issuecomment-1849288416
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving away from vendored boost has broken the build for me:

```
...
include/boost/math/tools/config.hpp:23:6: error: #warning "The minimum language standard to use Boost.Math will be C++14 starting in July 2023 (Boost 1.82 release)" [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wcpp-Werror=cpp8;;]
cc1plus: all warnings being treated as errors
...
```
