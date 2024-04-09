From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainstem: init at 2.10.5
Date: Tue, 09 Apr 2024 22:01:21 +0000
Message-ID: <302833.r1990218429@nixpkgs.nixlore.dev>
In-Reply-To: <302833@nixpkgs.nixlore.dev>
References: <302833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302833#pullrequestreview-1990218429
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Irrelevant nits:

I'd use `nixfmt-rfc-style` (because why not) and I'd generally write `"''${!outputDev}"` (`Bin`, `Doc`, `Lib`) instead of `$dev` (etc) so the phases are agnostic of `outputs`. Obviously it doesn't matter in this PR, but I think it's a reasonable default

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
