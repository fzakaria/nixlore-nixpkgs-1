From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: exodus ("The requested URL returned error: 403")
Date: Sun, 02 Jun 2024 16:19:41 +0000
Message-ID: <313548.c2143921797@nixpkgs.nixlore.dev>
In-Reply-To: <313548@nixpkgs.nixlore.dev>
References: <313548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313548#issuecomment-2143921797
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here, I guess they are doing some browser validation now. Changing user agent does not help (doesn't matter wget or curl).
Using `requireFile` seems like the only solution if they are far too much against the idea of automated downloading.
