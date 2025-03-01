From: "mjmaurer" <mjmaurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: add playwright version
Date: Sat, 01 Mar 2025 01:55:40 +0000
Message-ID: <354796.c2691835825@nixpkgs.nixlore.dev>
In-Reply-To: <354796@nixpkgs.nixlore.dev>
References: <354796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354796#issuecomment-2691835825
X-GitHub-Login: mjmaurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@softinio @johnkferguson FYI I opened an issue and PR for this: https://github.com/NixOS/nixpkgs/issues/385961

If you're eager, you can just copy over the derivation and use it locally instead of cloning nixpkgs. Here's mine: https://github.com/mjmaurer/infra/blob/main/home-manager/modules/aider/aider-deriv.nix
