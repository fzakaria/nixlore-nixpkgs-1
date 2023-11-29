From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pastebinit: change upstream to maintained fork, add tests, and manpage
Date: Wed, 29 Nov 2023 19:38:58 +0000
Message-ID: <270974.c1832586723@nixpkgs.nixlore.dev>
In-Reply-To: <270974@nixpkgs.nixlore.dev>
References: <270974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270974#issuecomment-1832586723
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I agree with you. Failing tests most likely indicate an error with the pastebin server more than the pastebin client itself, I think. I remember getting this error randomly, just waiting a bit, and then the tests randomly passing again. And this is without counting exceptions, like Debian's pastebin needing to be at least 3 lines long, or Ubuntu’s needing to be signed in to view (but ironically not to post). I’ll make another commit to remove the tests.

> On Nov 29, 2023, at 13:46, Arnout Engelen ***@***.***> wrote:
>
> view it on GitHub <https://github.com/NixOS/nixpkgs/pull/270974#pullrequestreview-1755769245>
