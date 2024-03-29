From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Fri, 29 Mar 2024 22:04:02 +0000
Message-ID: <300028.c2027777744@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027777744
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could switch to the generated tarball, but until the situation is clarified (who and what has been compromised? for how long? for what purpose?) it's safer to just revert.
