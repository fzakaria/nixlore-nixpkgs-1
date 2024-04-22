From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abstraction docs: keep enablePHP in all examples to avoid confusion
Date: Mon, 22 Apr 2024 10:44:28 +0000
Message-ID: <284906.c2069070693@nixpkgs.nixlore.dev>
In-Reply-To: <284906@nixpkgs.nixlore.dev>
References: <284906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284906#issuecomment-2069070693
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse pointed out that the usage of `enablePHP` shouldn't be encouraged, `services.phpfpm` should be preferred whenever possible. See https://github.com/NixOS/nixpkgs/pull/88505#issuecomment-632575200

I created #305966 to address this, superseding this PR.
