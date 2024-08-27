From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] miscellaneous swig3 -> swig4 updates
Date: Tue, 27 Aug 2024 04:09:43 +0000
Message-ID: <337609.c2311530871@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609#issuecomment-2311530871
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be reasonable just to do the bump, if most of the users of it are expected to take the upgrade as uneventfully as these. We’re going to be doing the same for FFmpeg in the next staging cycle, so pinning stuff that breaks to `swig3` will just be more of the same, especially if you’re willing to help triage :)
> 
> OTOH, this PR is clearly an improvement so if you wanted to continue with this approach that’s fine with me too. (And of course explicit unnecessary `swig3` pins should definitely go.)

Sounds good to me - I'll close this PR and create one PR to lift all possible explicit uses of swig3 and another onto staging to bump the default.
