From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.huggingface-hub: 0.27.1 -> 0.28.1, python312Packages.transformers: 4.48.1 -> 4.48.2
Date: Thu, 30 Jan 2025 22:02:35 +0000
Message-ID: <378039.c2625690461@nixpkgs.nixlore.dev>
In-Reply-To: <378039@nixpkgs.nixlore.dev>
References: <378039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378039#issuecomment-2625690461
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running `nixpkgs-review` and so far so good. I'm curious about the huge fanout and wondering what package is the culprit. Surely all the downstream packages aren't importing this directly?

EDIT: I think it's `gradio` with 74 direct dependencies. Unfortunately, it's not optional in the `gradio` source. ☹️
