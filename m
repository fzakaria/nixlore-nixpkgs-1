From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.17.2 -> 4.18.5
Date: Thu, 29 Aug 2024 17:03:49 +0000
Message-ID: <338208.c2318391540@nixpkgs.nixlore.dev>
In-Reply-To: <338208@nixpkgs.nixlore.dev>
References: <338208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338208#issuecomment-2318391540
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe https://github.com/NixOS/nixpkgs/pull/281657 might be missing in your history, would you try rebasing on master to make sure it still builds? I think we can(or maybe even have to?) remove the patch I left there last time, as it should already be included in the new release.
