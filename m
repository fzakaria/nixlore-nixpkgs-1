From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 2.14.17 -> 3.0.12
Date: Fri, 05 Jul 2024 06:51:00 +0000
Message-ID: <324551.c2210296671@nixpkgs.nixlore.dev>
In-Reply-To: <324551@nixpkgs.nixlore.dev>
References: <324551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324551#issuecomment-2210296671
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the mobile app automatically updates and leaves the database in a state that's unusable for users with version <3 - we _have_ to backport this update to 24.05, right?
