From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qpdfview
Date: Sun, 15 Sep 2024 15:53:32 +0000
Message-ID: <342087.c2351650721@nixpkgs.nixlore.dev>
In-Reply-To: <342087@nixpkgs.nixlore.dev>
References: <342087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342087#issuecomment-2351650721
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can tell from the log that the install path is not passed correctly, but my build still succeeds. Odd. In any case, I will open a PR to fix it, hopefully you can confirm it works.
