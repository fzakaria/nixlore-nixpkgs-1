From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: add withSystemd option
Date: Sat, 10 May 2025 08:50:58 +0000
Message-ID: <405583.c2868655337@nixpkgs.nixlore.dev>
In-Reply-To: <405583@nixpkgs.nixlore.dev>
References: <405583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405583#issuecomment-2868655337
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes adds make systemd a conditional dependency of xwayland and eliminates it as a transititive dependency of downstream packages.

Reviewers are expected to look at the changes and not just the comments. They must also be able to understand the Nix language and infer what the results of evaluation would be. They should also be able to provide reasoning for rejecting changes.
