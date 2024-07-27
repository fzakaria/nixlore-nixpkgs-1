From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Sat, 27 Jul 2024 01:56:45 +0000
Message-ID: <330066.c2253705800@nixpkgs.nixlore.dev>
In-Reply-To: <330066@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#issuecomment-2253705800
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ohh! GitHub Actions can actually do this very nicely with [a workflow command](https://docs.github.com/en/actions/using-workflows/workflow-commands-for-github-actions#setting-a-warning-message):
> 
> ```
> echo "::warning file=app.js,line=1,col=5,endColumn=7::Missing semicolon"
> ```
> 
> This should highlight the problematic lines in the file view of PRs!

Great idea! It works now: https://github.com/Aleksanaa/nixpkgs/pull/1/files
