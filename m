From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/actual: explicitly create user and group
Date: Sun, 22 Jun 2025 12:02:18 +0000
Message-ID: <418909.c2994152214@nixpkgs.nixlore.dev>
In-Reply-To: <418909@nixpkgs.nixlore.dev>
References: <418909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418909#issuecomment-2994152214
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking further, yes I agree this would break existing installations as DynamicUser UID/GIDs have their own range and I can't tell if SystemD would correct ownership.

Perhaps I misunderstand DynamicUser as I'm not familiar with it. I was setting up either impermanence or certs for Actual and configured it as actual:actual, but got errors that the user and group did not exist, ergo creating the user.
