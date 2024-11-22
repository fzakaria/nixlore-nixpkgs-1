From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Fri, 22 Nov 2024 16:54:45 +0000
Message-ID: <358116.c2494267287@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2494267287
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have very little idea why it’d be failing only on `x86_64-darwin`, I’m afraid. I assume we have to use that `libgit2` fork and can’t use upstream? That seems problematic in its own right, as it hasn’t been updated in a year and there have been `libgit2` CVEs since.
