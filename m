From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: init at 1.3.7
Date: Wed, 26 Mar 2025 19:05:07 +0000
Message-ID: <383450.c2755483911@nixpkgs.nixlore.dev>
In-Reply-To: <383450@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450#issuecomment-2755483911
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, what's worth mentioning is that `buildbox-run` doesn't exist until it's symlinked. It has to be symlinked to a certain backend - and generally at the moment most projects will use bubblewrap.
