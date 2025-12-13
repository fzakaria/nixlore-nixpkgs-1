From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sat, 13 Dec 2025 19:32:31 +0000
Message-ID: <385143.c3649738301@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-3649738301
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is a decision to go ahead with the concept of desync then I am willing to adjust this PR to get to a better technical result; but I will not make significant effort on this until I hear of that.

To be honest rejecting this is basically, to me, throwing away all that Nix brings as benefits — what's the point of NixOS compared to eg. Ansible on Fedora, if not the ability to mix packages at different versions? Why do we even put up with the hassle of having to redo basically all of the packages and having lots of things break if not for that benefit? These are all questions I've been asking myself recently. But I have exhausted all my efforts pushing this early this year; and seeing such irreconcilable differences in opinion is a significant part of my loss of energy as a maintainer. So I will not expend even more energy there until I know that if it's technically good it will be accepted.
