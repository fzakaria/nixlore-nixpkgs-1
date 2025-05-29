From: "teekuningas" <teekuningas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Thu, 29 May 2025 12:00:53 +0000
Message-ID: <411459.c2919188473@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#issuecomment-2919188473
X-GitHub-Login: teekuningas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will the following
```
(python312.withPackages (ps: with ps; [ llm llm-ollama ]))
```
still work fine if needed? Thanks for all the plugin updates!
