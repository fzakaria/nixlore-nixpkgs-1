From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: forgejo: Static File Root Path: "@data@" Is REQUIRED but not accessible.
Date: Thu, 28 Mar 2024 19:13:34 +0000
Message-ID: <299802.c2025928358@nixpkgs.nixlore.dev>
In-Reply-To: <299802@nixpkgs.nixlore.dev>
References: <299802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299802#issuecomment-2025928358
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is #299811 now.



> I heard substituteInPlace has a new --replace-fail option(?). Using that should prevent silent failures like this.

From what I can tell, `--replace-fail` does not apply to `--subst-var`.
But feel free to check and write a review in #299811 :)
