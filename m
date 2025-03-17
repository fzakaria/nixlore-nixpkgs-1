From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Add ID mapping option to `containers.<name>.bindMounts`
Date: Mon, 17 Mar 2025 06:54:42 +0000
Message-ID: <329530.c2728381749@nixpkgs.nixlore.dev>
In-Reply-To: <329530@nixpkgs.nixlore.dev>
References: <329530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329530#issuecomment-2728381749
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nerglej `idmap` is one of the bind mount options, and my example shows how it can be inserted, in the generated commandline, at the expected position by nspawn.
