From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: pass check-related args whenever specified
Date: Thu, 23 Jan 2025 14:03:23 +0000
Message-ID: <376060.c2609890925@nixpkgs.nixlore.dev>
In-Reply-To: <376060@nixpkgs.nixlore.dev>
References: <376060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376060#issuecomment-2609890925
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Therefore, such packages already separate their tests into `passthru.tests`, even if `separateChecks` is not implemented.
> 

I understand this as we add such guards as a shorthand to "move" the attributes to `passthru.tests` so we could write, e.g., `passthru.tests.check = self.overridePythonAttrs { doCheck = true; };` without having to manually place all the check-related attributes under the definition of `passthru.tests.check`. Is that correct?

If so, why do people not just define the check-related attributes under the package test definition (e.g., the `passthru.tests.check` above)?
