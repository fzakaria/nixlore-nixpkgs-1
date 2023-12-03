From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/customisation: fix eval error (attribute "levenshtein" missing)
Date: Sun, 03 Dec 2023 04:52:17 +0000
Message-ID: <271806.c1837368881@nixpkgs.nixlore.dev>
In-Reply-To: <271806@nixpkgs.nixlore.dev>
References: <271806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271806#issuecomment-1837368881
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure where was this introduced but it's odd that this went past the CI

One of the curses of lazy eval. We only hit these issues on error conditions, which are not triggered in nixpkgs.
