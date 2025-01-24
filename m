From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixosTests: no aliases allowed
Date: Fri, 24 Jan 2025 22:35:50 +0000
Message-ID: <370075.c2613524464@nixpkgs.nixlore.dev>
In-Reply-To: <370075@nixpkgs.nixlore.dev>
References: <370075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370075#issuecomment-2613524464
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That being said, don't we require that nixpkgs must evaluate with `allowAliases = false;`?

We do require that.

> Any reason we're not doing that for NixOS (and its tests)? 

I don't know of one, and I suspect it doesn't exist.

> I'm wondering if that'd be the thing to do here, even though it's way more invasive.

I want to do that quite badly, since that's a much more holistic and "good" fix than this small quality of life PR. I'll go looking for the line that brings in pkgs, but if you see it, please let me know.
