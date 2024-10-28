From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Mon, 28 Oct 2024 02:11:12 +0000
Message-ID: <347222.c2440373545@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2440373545
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On another topic: why not repackage the binary provided by the github-project of zen browser instead of building the whole thing from scratch?

Because binaries are not as auditable, and now you're trusting those builds. Plus you can do more with a package that actually compiles it :p
