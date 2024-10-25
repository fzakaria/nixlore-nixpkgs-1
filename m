From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: Deprecate and remove (buildPython* { ... }).override
Date: Fri, 25 Oct 2024 18:10:05 +0000
Message-ID: <333670.c2438515500@nixpkgs.nixlore.dev>
In-Reply-To: <333670@nixpkgs.nixlore.dev>
References: <333670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333670#issuecomment-2438515500
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In very particular, `pythonPackagesExtensions = [(py-fi: py-pre: { ${_1} = py-pre.${_1}.overridePythonAttrs _2; })]` should be a "supported" expression, but clearly always has been broken (only now visibly so).

It sounds like an obvious bug should `pythonPackagesExtensions` not support `overridePythonAttrs`.
