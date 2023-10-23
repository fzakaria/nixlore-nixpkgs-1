From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 03:35:37 +0000
Message-ID: <262789.c1774378800@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#issuecomment-1774378800
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can the flutter build code be patched to get the version from an environment variable given at build time?

I looked into this, but the Flutter version code is actually quite complicated and involves large classes with numerous fields. A patch would be quite intrusive, and doesn't seem worth maintaining. I'm happy to be proven wrong, though.
