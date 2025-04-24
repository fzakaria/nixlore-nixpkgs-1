From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apparmor is broken
Date: Thu, 24 Apr 2025 08:51:59 +0000
Message-ID: <347490.c2826850451@nixpkgs.nixlore.dev>
In-Reply-To: <347490@nixpkgs.nixlore.dev>
References: <347490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347490#issuecomment-2826850451
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching this isn't all that complicated, if there wasn't the language translation layer there somewhere...

I opened https://gitlab.com/apparmor/apparmor/-/merge_requests/1652, lets see what will happen.
