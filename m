From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 08:03:02 +0000
Message-ID: <320189.c2194049834@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#issuecomment-2194049834
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try building this on your own machine before pushing? Because it fails for at least two immediate reasons - `buildPythonApplication` is not at the top-level, and `pythonPackages` uses `python2` which is marked as insecure

Yes I was able to build without issues. Good to know `pythonPackages` uses `python2`. Nobbz told me to use that. Hence, why I made the modification. But I wasn't aware of that detail until now.
