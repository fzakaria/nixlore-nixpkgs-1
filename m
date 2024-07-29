From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kommit: init at 1.6.0
Date: Mon, 29 Jul 2024 08:31:00 +0000
Message-ID: <326325.c2255323992@nixpkgs.nixlore.dev>
In-Reply-To: <326325@nixpkgs.nixlore.dev>
References: <326325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326325#issuecomment-2255323992
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. But if I run `kommitdiff`, `kommitmerge` or `kommit {diff,merge}`, then Kommit will segfault.

I only packaged this to evaluate Kommit and it turns out I won't actively use it. Would you like to have a package in nixpkgs that exists, but is unmaintained and does not completely work, or rather not have the package? In the latter case we should close the PR and hope that it is found by someone who is more interested in using Kommit.
