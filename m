From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: add patch removing const statement
Date: Fri, 14 Feb 2025 12:59:47 +0000
Message-ID: <381493.r2617734385@nixpkgs.nixlore.dev>
In-Reply-To: <381493@nixpkgs.nixlore.dev>
References: <381493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381493#pullrequestreview-2617734385
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to instead disable the check when `stdenv.isDarwin`, or does it completely fail to compile, not just some check? If so, perhaps it's preferred to just skip the check on darwin.
