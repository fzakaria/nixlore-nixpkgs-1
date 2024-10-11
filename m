From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add zh-TW locale
Date: Fri, 11 Oct 2024 16:05:25 +0000
Message-ID: <344294.c2407714536@nixpkgs.nixlore.dev>
In-Reply-To: <344294@nixpkgs.nixlore.dev>
References: <344294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344294#issuecomment-2407714536
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And how much space would zh-TW locale take? Most of the previous locales were basically by a single user's PR.

I guess eventually we will be forced to learn to split locales into single packages with the wrapper making sure that the chosen ones are made available, but that requires multiple rebuilds to figure out…
