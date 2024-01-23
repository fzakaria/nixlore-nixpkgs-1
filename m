From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add -Wno-error=format-overflow if isPower
Date: Tue, 23 Jan 2024 00:11:33 +0000
Message-ID: <282607.c1905059647@nixpkgs.nixlore.dev>
In-Reply-To: <282607@nixpkgs.nixlore.dev>
References: <282607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282607#issuecomment-1905059647
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's very odd that these log_error_errno macros fail because some of the things to log is null, on one specific architecture.

I also find this so odd that I'm not very happy merging this until it's understood *why* this is happening.
