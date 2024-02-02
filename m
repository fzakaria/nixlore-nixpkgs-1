From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240201
Date: Fri, 02 Feb 2024 14:56:57 +0000
Message-ID: <285578.r1859451681@nixpkgs.nixlore.dev>
In-Reply-To: <285578@nixpkgs.nixlore.dev>
References: <285578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285578#pullrequestreview-1859451681
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the update, @Ma27.

If you feel like it maybe you'd like to seize the opportunity to improve the default.nix by using `hash` instead of `sha256` in `fetchFromGitHub` (see suggestion and comment below).

Reviewed-by: afh <afh@users.noreply.github.com>
