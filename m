From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Tue, 09 Apr 2024 12:13:53 +0000
Message-ID: <301354.c2045016859@nixpkgs.nixlore.dev>
In-Reply-To: <301354@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#issuecomment-2045016859
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the conflicts and changed the libiconv tests to execute depending on whether a `tests` option was set (rather than whether it detected ATF).
