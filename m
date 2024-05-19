From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llmx: init at 0.0.21a0
Date: Sun, 19 May 2024 18:53:32 +0000
Message-ID: <312953.c2119328250@nixpkgs.nixlore.dev>
In-Reply-To: <312953@nixpkgs.nixlore.dev>
References: <312953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312953#issuecomment-2119328250
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are tests present. At first glance, using `pytestCheckHook` should execute them.
> 
> Please add `pythonImportsCheck`.

Tests try to access OpenAI, google with API from env.
