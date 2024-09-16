From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: add passthru.binlore
Date: Mon, 16 Sep 2024 21:41:42 +0000
Message-ID: <342401.c2354077298@nixpkgs.nixlore.dev>
In-Reply-To: <342401@nixpkgs.nixlore.dev>
References: <342401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342401#issuecomment-2354077298
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m now realizing that this PR actually shouldn’t be merged. This PR would add lore that says that `msmtp` cannot run its arguments. In reality, `msmtp` actually does run some of its arguments (See [`--passwordeval`](https://marlam.de/msmtp/msmtp.html#index-_002d_002dpasswordeval)).

Oops.
