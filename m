From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Tue, 21 May 2024 20:09:29 +0000
Message-ID: <313420.c2123361476@nixpkgs.nixlore.dev>
In-Reply-To: <313420@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#issuecomment-2123361476
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this PR is approved, would the following be necessary?

1. Would a release note be needed? The change is not breaking, however it massively simplifies how overlays may add or shadow pass' extensions; and
2. Would this PR justify a backport? As stated before, it's a non breaking change that facilitates pass' extensions overlays.
