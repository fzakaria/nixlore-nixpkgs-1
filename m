From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: prefer 'umask' over 'chmod'
Date: Sun, 21 Apr 2024 21:02:17 +0000
Message-ID: <290018.c2068196834@nixpkgs.nixlore.dev>
In-Reply-To: <290018@nixpkgs.nixlore.dev>
References: <290018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290018#issuecomment-2068196834
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, run a reasonably complex wordpress site and see if it works and that files get created with the correct permissions.

The problem with this PR is that you claim to have never actually tested this other than running the smoke test. No committer will feel comfortable merging that.
