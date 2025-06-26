From: "jed-richards" <jed-richards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.llm-perplexity: init at 2025.6.0
Date: Thu, 26 Jun 2025 19:36:29 +0000
Message-ID: <420024.rc2169831228@nixpkgs.nixlore.dev>
In-Reply-To: <420024.patch.1e2188d53780@nixpkgs.nixlore.dev>
References: <420024@nixpkgs.nixlore.dev> <420024.patch.1e2188d53780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420024#discussion_r2169831228
X-GitHub-Login: jed-richards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
> @@ -85,6 +85,7 @@ let
>        llm-openai-plugin ? false,
>        llm-openrouter ? false,
>        llm-pdf-to-images ? false,
> +      llm-perplexity ? false,

**note:** Forgot to add this in the initial PR.
