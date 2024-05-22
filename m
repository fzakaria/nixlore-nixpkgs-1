From: "zarthross" <zarthross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_iterm2:_3.4.23_=E2=86=92_3.5.2?=
Date: Wed, 22 May 2024 16:56:12 +0000
Message-ID: <313708.r2071838682@nixpkgs.nixlore.dev>
In-Reply-To: <313708@nixpkgs.nixlore.dev>
References: <313708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313708#pullrequestreview-2071838682
X-GitHub-Login: zarthross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> - Using OpenAI's ChatGPT API, iTerm2 can now write
>   commands for you, interpret the output of
>   commands, and guide you towards a goal. See the
>   AI section below for details.

There is serious debate in the Issue boards for iterm2 to disable these features by default, and it seems that even if you provide an invalid API key, some details about the terminal input is making its way to OpenAI.... I recommend we don't merge this release into Nix.

https://gitlab.com/gnachman/iterm2/-/issues/11475
