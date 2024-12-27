From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3_4_{8_5,8,11,12}: fix clang-19 build
Date: Fri, 27 Dec 2024 20:04:49 +0000
Message-ID: <368333.c2563997409@nixpkgs.nixlore.dev>
In-Reply-To: <368333@nixpkgs.nixlore.dev>
References: <368333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368333#issuecomment-2563997409
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will conflict with #327052 though we should still add the patches there.

I see -- using nixfmt really makes a mess of things. with that change merged this one doesn't really matter. nothing uses 4_12 and can get dropped. one thing uses 4_11 and it is broken anyway and one thing uses 4_8_5 which is also broken. 4_13 should be updated to the most recent version which came out a couple of weeks ago. you're free to take the patches from this change.
