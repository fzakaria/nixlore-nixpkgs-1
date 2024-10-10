From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Thu, 10 Oct 2024 03:40:29 +0000
Message-ID: <347222.c2403875063@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2403875063
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey I seems to have a build failure :
> 
> ```shell
> ➜ nix run nixpkgs#nixpkgs-review -- pr --print-result 347222 --no-shell
> [...]
> 
> [1/0/2 built] building zen-browser-unwrapped-1.0.1-a.7 (buildPhase): 00:22:21 Javascript error: chome://browser/content/parent/ext-browser.js, line: TypeError: currentTab.linkedBrowser is null 
> ```
> 
> Does someone got the same ? The thing is the build seems to be stuck forever in this state

That is not a build failure. The build continues and succeeds. I saw the same log message, but it had no effect on the success of the build.
