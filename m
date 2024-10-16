From: "scraptux" <scraptux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] grpc: add coments about updating related python packages for compatibility
Date: Wed, 16 Oct 2024 19:55:04 +0000
Message-ID: <349050.c2417819049@nixpkgs.nixlore.dev>
In-Reply-To: <349050@nixpkgs.nixlore.dev>
References: <349050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349050#issuecomment-2417819049
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test will obviously fail currently, but should pass once all packages have the same version and will help to prevent incompatibilities in the future. I don't feel to good about merging a failing test but I think it makes sense in this context. Let me know if you have concerns.

Great idea! I believe merging now should not be a problem. Since the latest version is 1.66.2 now anyways, I think we should create a PR updating all packages once this one is merged.
