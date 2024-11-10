From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcodes: 1.5.0 -> 1.6.0, move to `by name`, `with lib;` cleanup, RFC format
Date: Sun, 10 Nov 2024 07:22:30 +0000
Message-ID: <354932.c2466620312@nixpkgs.nixlore.dev>
In-Reply-To: <354932@nixpkgs.nixlore.dev>
References: <354932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354932#issuecomment-2466620312
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the problem is that you have to use the Swift `stdenv`. I forget why.
