From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI does not request review on some prs
Date: Sun, 02 Feb 2025 19:21:43 +0000
Message-ID: <378595.c2629521765@nixpkgs.nixlore.dev>
In-Reply-To: <378595@nixpkgs.nixlore.dev>
References: <378595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378595#issuecomment-2629521765
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the only thing we can do here is to throw an error for the Eval / Comparison case, which I did in #378909.
