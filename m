From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weather-fetch: init at 1.0.0
Date: Mon, 02 Jun 2025 13:24:24 +0000
Message-ID: <413215.r2888378806@nixpkgs.nixlore.dev>
In-Reply-To: <413215@nixpkgs.nixlore.dev>
References: <413215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413215#pullrequestreview-2888378806
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to nixpkgs and thank you for your contribution!

I have some suggestions regarding the addition of your program `weather-fetch`

> Feel free to adjust this template to better fit the specifics of your package. If you have any further questions or need assistance with the PR process, don't hesitate to ask!

Was your PR description generated using an LLM? We provide a PR template which contains really useful information for reviewers, so please do not remove it from your description. No need to delete the one you currently have, as it also provided some insights.

Please also do not add a submodule for your derivation but include it in in-tree in the `pkgs/by-name/we/weather-fetch` directory. Use you current derivation and other python derivations as a basis for that. You can also refer to the [chapter in the nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-function) if you like to.

This package may also fall under the category of ["too niche"](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package), but this is just my perception and does not have to be a show stopper. We can continue with the PR and see what others think.

Thank you again for the contribution, if you need help in any of the steps or have question, please reach out and I can assist you if needed.
