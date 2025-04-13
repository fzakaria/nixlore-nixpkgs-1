From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: unset `QT_STYLE_OVERRIDE`
Date: Sun, 13 Apr 2025 13:39:28 +0000
Message-ID: <398322.r2762763068@nixpkgs.nixlore.dev>
In-Reply-To: <398322@nixpkgs.nixlore.dev>
References: <398322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398322#pullrequestreview-2762763068
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Unsetting `QT_STYLE_OVERRIDE` seems pretty hacky. That's why I never considered it as a proper fix. I'm not blocking this however. Just wondering if there might be a better solution. :slightly_frowning_face: 

Let's merge if this fixes the problem for most people.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
