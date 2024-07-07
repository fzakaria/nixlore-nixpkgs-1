From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-horus: init at 1.1.9
Date: Sun, 07 Jul 2024 19:13:17 +0000
Message-ID: <324154.r2161908664@nixpkgs.nixlore.dev>
In-Reply-To: <324154@nixpkgs.nixlore.dev>
References: <324154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324154#pullrequestreview-2161908664
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i know i said we weren't too picky about addons but maybe we should draw the line somewhere... 😅

maybe this is better off in a flake or something?

specifically these points combined make me think this isn't great to include in nixpkgs:
- this addon doesn't have its own website or source of information
- it doesn't have its own repo
- requires software we don't have packaged yet
- contents are questionable... though i don't know if we actually have a policy on that or not
