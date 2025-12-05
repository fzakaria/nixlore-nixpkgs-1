From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Fri, 05 Dec 2025 23:34:54 +0000
Message-ID: <388463.c3618962137@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3618962137
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jappie3 Thanks for this. I'm using this successfully on macOS after fixing a `libiconv` related issue with the help of @reckenrode by setting `NIX_LDFLAGS` to `"-liconv"`. Can you rebase to master? Is this ready to merge?
