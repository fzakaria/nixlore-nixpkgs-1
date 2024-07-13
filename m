From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 13:58:02 +0000
Message-ID: <307880.c2226916241@nixpkgs.nixlore.dev>
In-Reply-To: <307880@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#issuecomment-2226916241
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Welp, okay. The PIE change is now _really_ a documentation change. The `-pie` flag does nothing on Darwin, which caused ATF to fail to build due to `-Werror,-Wunused-command-line-argument`.~~

Update: I dropped the PIE change for now. It should be done in its own PR, so the message can be reviewed and any special handling implemented in the wrapper to fake support for the flag.
