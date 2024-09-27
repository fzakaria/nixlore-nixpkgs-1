From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsop: init at 0.3.9
Date: Fri, 27 Sep 2024 21:14:52 +0000
Message-ID: <344650.c2380068600@nixpkgs.nixlore.dev>
In-Reply-To: <344650@nixpkgs.nixlore.dev>
References: <344650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344650#issuecomment-2380068600
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> src fetcher gives a 502
```
$ nix-build -A rsop.src
/nix/store/aq6fhvg1qx14w63345j89mc5mcb8jx4p-source
```
Seems to work fine now. Maybe there was a codeberg outage?
