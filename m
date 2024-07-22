From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc{10,12}: fix builds on aarch64-darwin
Date: Mon, 22 Jul 2024 17:38:18 +0000
Message-ID: <329205.c2243479595@nixpkgs.nixlore.dev>
In-Reply-To: <329205@nixpkgs.nixlore.dev>
References: <329205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329205#issuecomment-2243479595
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having to compare against a branch is also not ideal, but comparing to a commit cherry-picks that commit. If the branch is updated, the patch will break. However, I think being updated is unlikely given that 10.5 should be the last release of GCC 10.
