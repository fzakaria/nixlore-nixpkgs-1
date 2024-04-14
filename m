From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.fzf.enable breaks some bash completions
Date: Sun, 14 Apr 2024 17:49:28 +0000
Message-ID: <303195.c2054132988@nixpkgs.nixlore.dev>
In-Reply-To: <303195@nixpkgs.nixlore.dev>
References: <303195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303195#issuecomment-2054132988
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this in master and now we're basically back to how the fzf module was previously, right? So then it should still be an issue when enabling `programs.fzf.fuzzyCompletion = true;`.

> As what I found this issue was already there previously but as most people didn't had the full integration enabled it didn't triggered the issue.
