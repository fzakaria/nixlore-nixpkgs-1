From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Thu, 02 May 2024 15:04:00 +0000
Message-ID: <308348.c2090759794@nixpkgs.nixlore.dev>
In-Reply-To: <308348@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#issuecomment-2090759794
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I did explain that we don't do that to avoid duplicating the bindings? I'm not too bothered about this though

I felt you were trying to say something in the commit message about the idea of duplicating the **contents** of `$ruby` in `$out`, or something alike. That's what I figured you meant here:

> There's two issues I'm having with separate outputs: I'm not picking up vim plugins from the separate vim output for whatever reason, but more importantly Nix complains about cyclic dependencies if we reference the ruby output from the vim output, so we'd require duplicating them.

Anyway, if I understood correctly, this idea was never implemented and we both agree that it wouldn't be right to implement it, so I don't think it is worth mentioning in the commit message.

You did sort of explained why we don't want the outputs to refer to each other, but that is better phrased in my version with all due respect :).
