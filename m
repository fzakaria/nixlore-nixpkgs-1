From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Node.js can become unkillable even with `kill -9` on Linux 6.1.113 or 6.6.57
Date: Wed, 13 Nov 2024 05:29:42 +0000
Message-ID: <355567.c2472428439@nixpkgs.nixlore.dev>
In-Reply-To: <355567@nixpkgs.nixlore.dev>
References: <355567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355567#issuecomment-2472428439
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you double check if it's possibly some instance of https://github.com/NixOS/nixpkgs/issues/353709 I understood from that issue that the causing code is from nodes and triggers a bug in the kernel (at least the lts<6.6.60), not sure about older than 6.6, but maybe it's worth a shot if it goes away on most recent 6.6ers to cross check if that is actually the same root cause
