From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langgraph: disable test that breaks under current pydantic
Date: Mon, 21 Apr 2025 19:47:09 +0000
Message-ID: <400467.c2819361528@nixpkgs.nixlore.dev>
In-Reply-To: <400467@nixpkgs.nixlore.dev>
References: <400467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400467#issuecomment-2819361528
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an upstream issue for this?

There is now: https://github.com/langchain-ai/langgraph/issues/4360

I also added this as a comment in `disabledTests`
