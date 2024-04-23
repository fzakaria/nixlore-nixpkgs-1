From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.11 -> 0.12
Date: Tue, 23 Apr 2024 14:33:20 +0000
Message-ID: <306077.c2072489190@nixpkgs.nixlore.dev>
In-Reply-To: <306077@nixpkgs.nixlore.dev>
References: <306077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306077#issuecomment-2072489190
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My strong suspicion is that it does succeed on older versions of macOS

Oh, that's sad.

> Sooo, I guess we just leave all the zig stuff as is and hope there's no input update until the release that breaks it?

You can still proceed with the version upgrade, just pin the failing packages to Zig 0.11. You can check #248153 to see how this was done.
