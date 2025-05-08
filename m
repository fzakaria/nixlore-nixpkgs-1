From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use binaryWrapper on darwin
Date: Thu, 08 May 2025 08:33:45 +0000
Message-ID: <404775.c2862220882@nixpkgs.nixlore.dev>
In-Reply-To: <404775@nixpkgs.nixlore.dev>
References: <404775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404775#issuecomment-2862220882
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This comment suggested to add some tests for the wrapper the last time we made the mistake: #385148 (comment) We should probably heed this advice now...

Adding functionality test cases is excellent idea, but I don't have an idea how to test the `--run` wrapper flag of `wrapFirefox`.

Perhapse the test cases should target `makeScriptWrapper` and `makeBinaryWrapper` instead of `wrapFirefox`?
