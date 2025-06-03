From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Tue, 03 Jun 2025 09:09:56 +0000
Message-ID: <412535.c2934272481@nixpkgs.nixlore.dev>
In-Reply-To: <412535@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#issuecomment-2934272481
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @liberodark, I don't want to hold this PR, but for better review experience as @wolfgangwalther suggested:

Could you split this into two commits? such that:

1. first one only holds automated changes by the script you are using
2. second one with the applied manual fixes.

We as commiters can squash merge the commits so don't worry about that.

EDIT: note that I haven't reviewed the new diff yet, so if drupol or wolfgangwalther has looked at the whole diff and want to merge, they can go ahead.
