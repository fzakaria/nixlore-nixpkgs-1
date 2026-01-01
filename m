From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Thu, 01 Jan 2026 11:47:25 +0000
Message-ID: <419493.c3703610258@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3703610258
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch was hurried. Unfortunately, this patch imports everything from the user's shell environment into the user's systemd environment. That's not exactly ideal. On top of that, I cannot find documentation on which environment variables are the responsibility of a DE to import into the user's session.
