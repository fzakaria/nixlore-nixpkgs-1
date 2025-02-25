From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.anthropic: 0.46.2 -> 0.47.2
Date: Tue, 25 Feb 2025 19:38:40 +0000
Message-ID: <385086.c2683095077@nixpkgs.nixlore.dev>
In-Reply-To: <385086@nixpkgs.nixlore.dev>
References: <385086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385086#issuecomment-2683095077
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested the following direct dependents, but they built without needing an upgrade.

- `home-assistant-component-tests.anthropic`
- `python312Packages.fschat`
- `python312Packages.instructor`
- `python312Packages.langsmith`
- `python312Packages.litellm`
- `python312Packages.sentry-sdk`
- `python312Packages.shiny`

Is there a good way to get a complete list of packages depending on `python312Packages.anthropic`? It seems like a good number of indirect dependencies are using `sentry-sdk` which uses `anthropic`.
