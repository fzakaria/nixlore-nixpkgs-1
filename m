From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.fstarlang.fstar-vscode-assistant: init at 0.17.1
Date: Thu, 27 Feb 2025 09:28:17 +0000
Message-ID: <385058.r2647151142@nixpkgs.nixlore.dev>
In-Reply-To: <385058@nixpkgs.nixlore.dev>
References: <385058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385058#pullrequestreview-2647151142
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

Thanks for your PR.

I have 2 remarks

1. Please move your extension in its own directory so that it can be automatically picked up for updates by the update bot.
2. In most of the `nixpkgs` the `meta` attribute is usually at the very end in the bottom.

Can you update your PR and set it back to ready so I can review it again?
