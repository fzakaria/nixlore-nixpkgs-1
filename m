From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Sun, 06 Apr 2025 04:52:10 +0000
Message-ID: <394797.c2781219519@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2781219519
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's all good heh. Yeah, this is going to be rolled out slowly. Once this lands, there'll be communication to the consumers of `meta.maintainers` to look into using it. I believe we already have that done via `hasNoMaintainers` covering teams (visible in the diff of this PR).
