From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: elmPackages.elm-format
Date: Thu, 02 Jan 2025 13:16:54 +0000
Message-ID: <370084.c2567761263@nixpkgs.nixlore.dev>
In-Reply-To: <370084@nixpkgs.nixlore.dev>
References: <370084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370084#issuecomment-2567761263
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible workaround could be to override the used stdenv to use `clang < 18`  as `cc`. As the linked issue describes, I've been trying to figure out the cause of the issue over christmas, but so far to no avail. Maybe the upstream developers will have some input in the coming days.
