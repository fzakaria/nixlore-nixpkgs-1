From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Mon, 02 Jun 2025 15:50:01 +0000
Message-ID: <411459.c2931345726@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#issuecomment-2931345726
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't checked the whole diff (it's quite a big one).

Yeah. I went back and forth about how to do this PR, and I think the best way is just to make the structure right and get it in.

> Here are a few remarks that apply to every file obviously.

Thanks, applied.

> How mature would you say these packages are?

They're pretty early, like the entirety of the LLM space. Since the `llm` ecosystem is based around plugins, there's going to be a mix. `llm-anthropic`, for instance, is very stable, as is `llm-gemini`. `llm-mistral` [just had work done](https://simonwillison.net/2025/May/29/llm-mistral-014/) to make tool support work. And the tool and fragment plugins are very much ... does this have value? Use it and see.

I anticipate seeing a different set of plugins being useful six months from now than are useful today. And while [simonw](https://simonwillison.net/) is the author of most of the plugins today, I anticipate that there will be load-bearing plugins from other authors in the months to come.

> Do you plan to regularly maintain/update all of them?

Yes, I do. I use `llm` on a regular basis, and I keep up with that emerging ecosystem closely.
