From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: 1.2.45 -> 1.2.46
Date: Tue, 01 Jul 2025 02:15:19 +0000
Message-ID: <420994.c3021483871@nixpkgs.nixlore.dev>
In-Reply-To: <420994@nixpkgs.nixlore.dev>
References: <420994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420994#issuecomment-3021483871
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that the tests passed on `x86_64-linux`, but failed on aarch64-linux due to an unknown error — even though connecting to localhost on port 80 succeeded!
In any case, I think this is sufficient to demonstrate that the version bump works, since it's just static PHP files served by a PHP server.
