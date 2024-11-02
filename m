From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: 2.16.2 -> 2.17.2
Date: Sat, 02 Nov 2024 20:25:45 +0000
Message-ID: <351550.c2453118258@nixpkgs.nixlore.dev>
In-Reply-To: <351550@nixpkgs.nixlore.dev>
References: <351550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351550#issuecomment-2453118258
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly, I don't see what the package update fixes. Would you please elaborate?

mlflow is a dependency of sagemaker-mlflow (which was boken before this) which in turn was breaking langgraph.
