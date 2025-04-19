From: "ed9w2in6" <ed9w2in6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.9.0 -> 2.1.0
Date: Sat, 19 Apr 2025 19:36:44 +0000
Message-ID: <398976.c2816839307@nixpkgs.nixlore.dev>
In-Reply-To: <398976@nixpkgs.nixlore.dev>
References: <398976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398976#issuecomment-2816839307
X-GitHub-Login: ed9w2in6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on a rewrite that built from source, in which using it to bisect revealed a regression from `v2.0.0` that will fail on macOS 11: https://github.com/mas-cli/mas/issues/781

Merging this may cause issues with users on older macOS version.
