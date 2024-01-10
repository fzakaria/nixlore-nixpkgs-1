From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Wed, 10 Jan 2024 21:33:11 +0000
Message-ID: <273807.c1885768996@nixpkgs.nixlore.dev>
In-Reply-To: <273807@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#issuecomment-1885768996
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2xsaiko That's very weird. I had the exact opposite issue, where mdb would be the only working version. Just in case the sandbox is failing, do you happen to have slapd in something like `/usr/libexec`?
