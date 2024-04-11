From: "busyboredom" <busyboredom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: Add optional global read capability
Date: Thu, 11 Apr 2024 01:26:48 +0000
Message-ID: <303253.c2048760577@nixpkgs.nixlore.dev>
In-Reply-To: <303253@nixpkgs.nixlore.dev>
References: <303253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303253#issuecomment-2048760577
X-GitHub-Login: busyboredom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a good security improvement for folks who need to backup data owned by multiple users and don't want to run backups as root. For example, on a server with separate users per service. The alternative is to have a separate repo per user and give up deduplication between users, but I was unhappy with that option.

Happy to add tests if this is a change we want to go forward with (just gotta figure out how testing works first, I'm new here).

Edit: Added a test.
