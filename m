From: "Elfahor" <Elfahor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ombi: add baseUrl option
Date: Mon, 15 Apr 2024 18:54:34 +0000
Message-ID: <284311.c2057595082@nixpkgs.nixlore.dev>
In-Reply-To: <284311@nixpkgs.nixlore.dev>
References: <284311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284311#issuecomment-2057595082
X-GitHub-Login: Elfahor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had forgotten this PR, but I think it actually doesn't work. I'll have to retest it, but I think Ombi needs write access to it's HTML files, which are in the Nix store. Idk why it worked the first time.

When I have the time, I will retest this, if it works I'll make these changes. Thank you!

On April 15, 2024 4:17:51 PM GMT+02:00, "éclairevoyant" ***@***.***> wrote:
>@eclairevoyant requested changes on this pull request.
>
>Hi, thanks for the contribution! Please rebase to drop the merge commit, as well as to drop the mdDoc removal commit (this was handled treewide).
>
>Otherwise the changes look good and I'll be happy to merge afterwards.
>
>
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/284311#pullrequestreview-2001249887
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
