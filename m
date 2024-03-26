From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/users-groups: fix broken linger
Date: Tue, 26 Mar 2024 12:55:49 +0000
Message-ID: <297782.r1960282468@nixpkgs.nixlore.dev>
In-Reply-To: <297782@nixpkgs.nixlore.dev>
References: <297782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297782#pullrequestreview-1960282468
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

+1 on this being a oneshot instead of part of activation scripts, +1 on looping over ls output instead of relying on globbing behaviour, +1 on introducing a test. Thanks a bunch!

Reviewed-by: amaxine <amaxine@users.noreply.github.com>
