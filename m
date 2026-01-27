From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Tue, 27 Jan 2026 12:32:10 +0000
Message-ID: <391574.c3804971068@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#issuecomment-3804971068
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pressing the Backspace key did not move the cursor backward. Furthermore, the following error appeared after logging in:
> 
> ```
> /nix/store/qm7yzix9jc0bwmBkOvw5Bbbnad99kiyl-set-environment:36: can't find terminal definition for $TERM
> /nix/store/qm7yzix9jc0bwmBkOvw5Bbbnad99kiyl-set-environment:56: can't find terminal definition for $TERM
> ```

After applying #483176, it no longer occurs.
