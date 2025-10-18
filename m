From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microcodeAmd-platomav: init at 0-unstable-2025-04-13
Date: Sat, 18 Oct 2025 04:34:51 +0000
Message-ID: <336331.c3417797045@nixpkgs.nixlore.dev>
In-Reply-To: <336331@nixpkgs.nixlore.dev>
References: <336331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336331#issuecomment-3417797045
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in https://github.com/NixOS/nixpkgs/pull/413202#issuecomment-3191796864, microcode images are signed and have to be verified by a kernel hash match, getting this isn't much of an issue.

> Yeah, given that all microcode is signed we could make this a user decision.

_Originally posted by @mweinelt in https://github.com/NixOS/nixpkgs/issues/413202#issuecomment-3191849162_
