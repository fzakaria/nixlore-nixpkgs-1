From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 06 Aug 2024 21:47:08 +0000
Message-ID: <301350.c2272207718@nixpkgs.nixlore.dev>
In-Reply-To: <301350@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#issuecomment-2272207718
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the argument order (attrset last)

Whoops, didn't mean to relitigate this. I just find it natural to order positional arguments from least dynamic to most dynamic, and I consider the substitutions to be the more dynamic value. EDIT: uhh wait, so actually I agree then.

> My view: YAGNI.

We know we need all the functionality, because otherwise it wouldn't already exist in the bash functions.
The real question is how to turn all the functionality into nice interfaces.

I completely understand the need to scope things down, but by saying we won't need it, you're denying a clear need.
I'm probably just taking these five words too literally, but we wouldn't be doing any of this if words didn't matter.

Or maybe I missed something; is this part of a larger plan you have in mind?

Please take my comments with a grain of salt - I think you're more aware of the big picture here than I am.
