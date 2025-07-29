From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Tue, 29 Jul 2025 04:23:00 +0000
Message-ID: <422311.c3130629353@nixpkgs.nixlore.dev>
In-Reply-To: <422311@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#issuecomment-3130629353
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > does `patsh` already solve the cross build issue?
> 
> yup, `patchShebangs` (default hook, gets run in fixupPhase) doesn't detect the target Bash, but Patsh does

That's good.  Do you know if there's an easy way to patch all the shebangs in the repo?  I have to patch some test scripts, but I think `patsh` only works for single files.  If not, I guess I can just use a loop.
