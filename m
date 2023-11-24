From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] teleport_11: add patch for recursive chown vulnerability
Date: Fri, 24 Nov 2023 12:00:19 +0000
Message-ID: <269524.c1825574601@nixpkgs.nixlore.dev>
In-Reply-To: <269524@nixpkgs.nixlore.dev>
References: <269524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269524#issuecomment-1825574601
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not chiming in in the original discussion.

Looks like there is actually a v11 release with the fix: https://github.com/gravitational/teleport/releases/tag/v11.3.27 . Shall we update `teleport_11` to this version instead?
