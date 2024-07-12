From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Fri, 12 Jul 2024 03:32:15 +0000
Message-ID: <325793.c2224358692@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-2224358692
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not uncommon is not the same as not what the developer intended, as quoted. Folks do stuff wrong all the time (it’s been a decade where I am still trying to get folks to stop using icon fonts, & look at any project with config not following XDG, `curl | sh`, committing `.{idea,vscode}`, using Docker instead of Nix, etc.) …what folks need are big projects setting good examples since the small projects copy from the big ones. I have been using Direnv in the way as the developer intends as a personal tool & these *14k projects on Microsoft Github* have taken that autonomy away instead giving me a warning banner which is a reminder that I won’t be able to easily modify `.envrc` for my needs. And often I just get/clone out a project to read some source code locally where my tooling is better than some slow code forge UX that doesn’t work without authentication.
