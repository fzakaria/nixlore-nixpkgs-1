From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vscode-fhs` starts with wmclass set as `code-url-handler`
Date: Sat, 16 Nov 2024 21:00:36 +0000
Message-ID: <344035.c2480808702@nixpkgs.nixlore.dev>
In-Reply-To: <344035@nixpkgs.nixlore.dev>
References: <344035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344035#issuecomment-2480808702
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed in https://github.com/microsoft/vscode/pull/231472. I believe version 1.95.0 includes this fix. Vscodium has only been updated two days ago and should be available in the cache in the following days.
Please reopen if this is still a problem.
