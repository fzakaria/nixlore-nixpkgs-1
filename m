From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptpad: missing coreutils
Date: Tue, 20 May 2025 05:34:09 +0000
Message-ID: <408753.c2893016610@nixpkgs.nixlore.dev>
In-Reply-To: <408753@nixpkgs.nixlore.dev>
References: <408753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408753#issuecomment-2893016610
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed run script incorrectly assumes ln is available in path, that's an easy fix.

I mean, I have `ln` in my path. But the service is inside systemd, so it should be broken for everyone, right?

Thank you very much for the fix and updates! <3
