From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.marus25.cortex-debug: init at 1.6.10
Date: Mon, 10 Feb 2025 21:24:05 +0000
Message-ID: <380416.c2649272722@nixpkgs.nixlore.dev>
In-Reply-To: <380416@nixpkgs.nixlore.dev>
References: <380416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380416#issuecomment-2649272722
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would move this extension in its own file so that it can be picked up automatically by rryan-tm when there is an update.

Check for example this PR @ https://github.com/NixOS/nixpkgs/pull/333623
