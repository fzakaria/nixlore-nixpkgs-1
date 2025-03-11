From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/startx: try to improve UX
Date: Tue, 11 Mar 2025 22:31:30 +0000
Message-ID: <388789.c2715848156@nixpkgs.nixlore.dev>
In-Reply-To: <388789@nixpkgs.nixlore.dev>
References: <388789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388789#issuecomment-2715848156
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this should have needed some more testing before merging. @gravndal for the moment you can set `generateScript = true` to avoid the error, it should not interfere with your script.
