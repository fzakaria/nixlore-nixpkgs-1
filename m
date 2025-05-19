From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put the linker for the target platform first
Date: Mon, 19 May 2025 14:54:47 +0000
Message-ID: <408710.c2891339191@nixpkgs.nixlore.dev>
In-Reply-To: <408710@nixpkgs.nixlore.dev>
References: <408710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408710#issuecomment-2891339191
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it’s just that that takes it from “good protection against something that shouldn’t be happening” to “gross hack that shuffles around which cases work and which are broken”. It was my original idea when I diagnosed this issue, but it seemed like too much of a hack. If you / @alyssais prefer it to the other PR then we can do it that way, though.
