From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Wed, 13 Nov 2024 18:47:15 +0000
Message-ID: <355716.r2434071004@nixpkgs.nixlore.dev>
In-Reply-To: <355716@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#pullrequestreview-2434071004
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many descriptions do not end with a period, and some are not capitalized correctly. Please fix this.

I believe `null` would be more appropriate for the logic that disables `http_port` and `https_port`. However, you might need to change these `null` values to `-1` specifically for the `genJqSecretsReplacementSnippet` context.

Additionally, you need to add a new module in the [NixOS 24.11 release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md#new-modules-sec-release-2411-new-modules) in alphabetical order.
