From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.{nvim-navbuddy, chatgpt-nvim, advanced-git-search-nvim}: enable nvimRequireCheck
Date: Wed, 23 Oct 2024 13:44:25 +0000
Message-ID: <350606.c2432251886@nixpkgs.nixlore.dev>
In-Reply-To: <350606@nixpkgs.nixlore.dev>
References: <350606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350606#issuecomment-2432251886
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ty for adding these simple tests, it's the only way that we can scale the vimPlugins infra. I hope we can run more busted tests for high-profile plugins as well. Other than that I wonder if we should move more confidential plugins to an overlay

Testing has been on my mind a lot lately. I really like a robust test suite to make you feel more confident in every change and reduce human error.
