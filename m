From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Sun, 20 Jul 2025 08:31:28 +0000
Message-ID: <425068.c3094349228@nixpkgs.nixlore.dev>
In-Reply-To: <425068@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#issuecomment-3094349228
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe we usually backport updates to unstable software, so it makes sense to backport the update to `nixfmt-rfc-style`, so that the package is up to date.
> 
> But I'm still not convinced we should backport the rename. Switching which package the `nixfmt` attribute refers to feels like something that should only be done on unstable.

I'm mostly thinking about the package bump for the backport, so a selective backport of that would be fine by me.

Edit: Anyone on 25.05 using `nixfmt-rfc-style` has an expectation that the results of this match the results of the official formatter used in nixpkgs. Thus, we *must* update the package.
