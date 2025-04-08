From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: shutdown build server in postPhases
Date: Tue, 08 Apr 2025 17:46:28 +0000
Message-ID: <397133.r2750907168@nixpkgs.nixlore.dev>
In-Reply-To: <397133@nixpkgs.nixlore.dev>
References: <397133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397133#pullrequestreview-2750907168
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving because I'm not particularly against this approach, would just prefer we default to not starting up the server since 99% of the cases use sandboxed builds by different users, with chroot and build a single project (`buildDotnetModule`).

Reviewed-by: GGG-KILLER <GGG-KILLER@users.noreply.github.com>
