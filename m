From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Mon, 19 Aug 2024 20:38:48 +0000
Message-ID: <334715.c2297411310@nixpkgs.nixlore.dev>
In-Reply-To: <334715@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#issuecomment-2297411310
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK, only `langgraph` is using `langgraph-sdk`. Furthermore, I haven't changed the current logic. Can you please further develop your point?

It looks like we're good then. I thought we might have added a need to keep the postgres checkpointer synchronized, but I see that's not needed.
