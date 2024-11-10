From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lean4: 4.10.0 -> 4.13.0
Date: Sun, 10 Nov 2024 23:23:45 +0000
Message-ID: <351485.c2466984052@nixpkgs.nixlore.dev>
In-Reply-To: <351485@nixpkgs.nixlore.dev>
References: <351485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351485#issuecomment-2466984052
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jthulhu, thanks for your detailed reply :slightly_smiling_face: 
> If you know of some place where people coordinate for packaging proof assistants in nixpkgs, I would be interested in it, to avoid redoing work someone else has already done.

I don't know of any place like that sorry.

> The bottom line is: if you have any idea about something I could do to help speeding up this process, I am open to hearing it.

I do have one idea. There is a bot that (sometimes) automatically creates PRs, such as https://github.com/NixOS/nixpkgs/pull/326019. When this happens, apparently maintainers can make a specific comment which causes the PR to automatically be merged. So presumably, once Lean is up to date, using this process might speed things up?

This is based on the following:

> ###### Maintainer pings
> 
> cc @Coda-Coda for [testing](https://github.com/ryantm/nixpkgs-update/blob/main/doc/nixpkgs-maintainer-faq.md#r-ryantm-opened-a-pr-for-my-package-what-do-i-do).
> 
> Tip
> 
> As a maintainer, if your package is located under `pkgs/by-name/*`, you can comment **`@NixOS/nixpkgs-merge-bot merge`** to automatically merge this update using the [`nixpkgs-merge-bot`](https://github.com/NixOS/nixpkgs-merge-bot).

From: https://github.com/NixOS/nixpkgs/pull/326019#issuecomment-2336544592

I'm more than happy for you to also be a `lean4` maintainer, if you'd like to :smiley:
