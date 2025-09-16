From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraSecrets option
Date: Tue, 16 Sep 2025 08:01:36 +0000
Message-ID: <394136.c3296421641@nixpkgs.nixlore.dev>
In-Reply-To: <394136@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136#issuecomment-3296421641
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All it does is expose already existing, already implemented functionality to the user for adding their own secrets to the Nextcloud config without constantly rewriting a single secret JSON file

Which means another thing we'd potentially need a migration path for if we need to change something around here and the downside still stands, confusing people on what to do.

I'm curious though what the other maintainers think (cc @provokateurin @dotlambda @britter and the author of the current secret handling @networkException ).
