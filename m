From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Fri, 21 Mar 2025 13:48:16 +0000
Message-ID: <390996.r2705957527@nixpkgs.nixlore.dev>
In-Reply-To: <390996@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#pullrequestreview-2705957527
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just a few nitpicks and a comment to explain what's going on in that exception handler.
Good call on the `MachineError` base exception class, naming is hard 👍

Reviewed-by: bew <bew@users.noreply.github.com>
