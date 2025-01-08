From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splitcode: add update script; 0.30.0 -> 0.31.2
Date: Wed, 08 Jan 2025 12:58:47 +0000
Message-ID: <370167.c2577614190@nixpkgs.nixlore.dev>
In-Reply-To: <370167@nixpkgs.nixlore.dev>
References: <370167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370167#issuecomment-2577614190
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the test was introduced in `97724a424116e4401ac8da7878699885352c46ac`. Disabling the test seems like a non-solution to me. I'd rather mark it as broken for `aarch64-linux` as that test demonstrates that the functionality is broken.
