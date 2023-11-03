From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodejs_(14|16): drop
Date: Fri, 03 Nov 2023 07:02:23 +0000
Message-ID: <264358.c1791965620@nixpkgs.nixlore.dev>
In-Reply-To: <264358@nixpkgs.nixlore.dev>
References: <264358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264358#issuecomment-1791965620
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a a little too early to remove nodejs 14 and 16. Sure, they are EOL but thanks to the intricacy of web frameworks, many web projects *still* run on one of those.

Also, openvscodeserver has been added in 23.05 and now it's being removed again in 23.11. Why is it straight up removed and not attempted to be updated? A lifetime of a single release is quite breaking.

As as side note, I think the users deserve to know how to acquire the old versions without having to read the source. Quite sure there will be *some* users that depend on those versions, whether we like it or not.
