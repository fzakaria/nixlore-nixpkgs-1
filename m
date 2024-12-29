From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdome2: remove gdome2
Date: Sun, 29 Dec 2024 18:59:43 +0000
Message-ID: <369189.c2564813316@nixpkgs.nixlore.dev>
In-Reply-To: <369189@nixpkgs.nixlore.dev>
References: <369189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369189#issuecomment-2564813316
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you move the dropping of `gdome2` from `workrave` either into the commit that removes `gdome2` or its own commit so that the `by-name` commit is only doing what’s necessary for the move? Looks great to me otherwise!
