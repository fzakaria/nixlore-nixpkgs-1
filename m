From: "mentalblock" <mentalblock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui and NLTK problems
Date: Wed, 04 Dec 2024 01:18:45 +0000
Message-ID: <361566.c2515945177@nixpkgs.nixlore.dev>
In-Reply-To: <361566@nixpkgs.nixlore.dev>
References: <361566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361566#issuecomment-2515945177
X-GitHub-Login: mentalblock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add more context, I am running Nixpkgs revision `55d15ad12a74eb7d4646254e13638ad0c4128776`.

I think there are a couple of issues here:
* The version of the `unstructured` Python dependency used `0.16.8` when the upstream open-webui project uses [0.15.9](https://github.com/open-webui/open-webui/blob/c4ea31357f49d08a14c86b2bd85fdcd489512e91/pyproject.toml#L68)
* There has been a refactoring of the NLTK code in the `unstructured` module with version [0.16.9](https://github.com/Unstructured-IO/unstructured/releases/tag/0.16.9), so that may hold some promise

This is a rabbit hole much deeper than I anticipated and will not be able to investigate more anytime soon.
