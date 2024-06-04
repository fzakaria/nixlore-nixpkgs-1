From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: enable updateAutotoolsGnuConfigScriptsHook
Date: Tue, 04 Jun 2024 22:33:56 +0000
Message-ID: <317218.c2148519349@nixpkgs.nixlore.dev>
In-Reply-To: <317218@nixpkgs.nixlore.dev>
References: <317218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317218#issuecomment-2148519349
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If upstream regenerates the configure script with a gnu-config that postdates https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0 then it will be fine. Until then we get errors from /usr/bin/uname not found.
