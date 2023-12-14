From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Thu, 14 Dec 2023 18:38:55 +0000
Message-ID: <273773.c1856389501@nixpkgs.nixlore.dev>
In-Reply-To: <273773@nixpkgs.nixlore.dev>
References: <273773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773#issuecomment-1856389501
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the rebase-noise, first wrote this as a new workflow (so it only runs when `doc/manpage-urls.json` changes) before realising I could do it in `doc/`'s build while still caching (based on the contents of `manpage-urls.json` and script), and without requiring a relaxed sandbox for network access.

PS: I forgot to say, but I did test that inserting a URL to a non-existent resource makes `checkManpageUrls` fail.
