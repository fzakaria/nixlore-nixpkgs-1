From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 124.0.6367.118 -> 124.0.6367.201
Date: Sat, 11 May 2024 02:50:26 +0000
Message-ID: <310658.c2105498058@nixpkgs.nixlore.dev>
In-Reply-To: <310658@nixpkgs.nixlore.dev>
References: <310658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310658#issuecomment-2105498058
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor please do atomic commits next time as required per our contributing guidelines[^1].

> - Create a commit for each logical unit.
> - [...]

Essentially, when you find yourself having to write a list of changes in commit message or PR comment, like you did in your opening comment:

> * Update google-chrome: 124.0.6367.118 -> 124.0.6367.201
> 
> * move to pkgs/by-name for easier maintainance
> 
> * add johnrtitor as maintainer
 
have multiple commits instead.

One for each bullet point.

Here that could have been:

1. `google-chrome: 124.0.6367.118 -> 124.0.6367.201`
1. `google-chrome: move to pkgs/by-name`
1. `google-chrome: add johnrtitor as maintainer` 

[^1]: https://github.com/NixOS/nixpkgs/blob/8c810f6f55ed3175b54378707e283a0cb4ccd745/CONTRIBUTING.md#commit-conventions
