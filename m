From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nautilus-typeahead: init at 46.2
Date: Tue, 17 Sep 2024 15:12:26 +0000
Message-ID: <335779.c2356188387@nixpkgs.nixlore.dev>
In-Reply-To: <335779@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779#issuecomment-2356188387
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~~ofborg eval~~

Ah, it seems that `lib.warn` will stop ofborg and prevent it from proceeding... I will push a commit to bump the AUR patch version such that the version mismatch is resolved, hence inhibiting the warning.
