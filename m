From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roboto-flex: init at 3.200
Date: Sat, 09 Nov 2024 21:38:23 +0000
Message-ID: <353851.c2466467617@nixpkgs.nixlore.dev>
In-Reply-To: <353851@nixpkgs.nixlore.dev>
References: <353851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353851#issuecomment-2466467617
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A package apparently depends on roboto, please fix that. See the CI eval error.

I am not understanding the issue reported by the CI eval error.

Is it related to the use of `rec` in the derivation?

Also after https://github.com/NixOS/nixpkgs/pull/354531 was merged today, I had to redo the undo and redo the changes, in order to solve merge conflicts. May it be related?
