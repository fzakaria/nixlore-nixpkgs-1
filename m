From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: ignore beta versions in updateScript
Date: Mon, 16 Dec 2024 13:50:36 +0000
Message-ID: <365538.c2545684372@nixpkgs.nixlore.dev>
In-Reply-To: <365538@nixpkgs.nixlore.dev>
References: <365538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365538#issuecomment-2545684372
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point of `.*` at the end is to ignore the beta version from remind beta tags (see [list of tags](https://salsa.debian.org/dskoll/remind/-/tags)).

A more precise regex would be `-BETA-[0-9]+`, but I didn't want to be too limiting. Happy to make the necessary adjustments if you think they are beneficial.
