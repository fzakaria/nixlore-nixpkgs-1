From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.45.2 -> 0.45.3
Date: Sun, 09 Mar 2025 10:02:47 +0000
Message-ID: <388401.c2708774451@nixpkgs.nixlore.dev>
In-Reply-To: <388401@nixpkgs.nixlore.dev>
References: <388401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388401#issuecomment-2708774451
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would just be very careful with selecting the correct versions of all dependencies. Since Anytype is in the middle of a backwards-incompatible underlying store implementation replacement, selecting the wrong versions here could have unfortunate consequences. That is why I refrained from updating the Anytype version as of now. I am waiting for the full 0.46.0 release. Consider this just as a word of caution that we need to be sure the versions are correct.
