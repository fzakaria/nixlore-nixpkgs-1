From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wluma:_4.4.0_=E2=86=92_4.5.1?=
Date: Thu, 19 Dec 2024 08:47:24 +0000
Message-ID: <366110.c2553100111@nixpkgs.nixlore.dev>
In-Reply-To: <366110@nixpkgs.nixlore.dev>
References: <366110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366110#issuecomment-2553100111
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Atemu,
Yes it fixes Major bugs,
As in wluma by default will crash on Hyprland or other some wlroots based compositor, 
but the version change fixes that issue by changing the default config..
Some memory leaks..
and many other minor fixes!

Here is the changelog if you would like
https://github.com/maximbaz/wluma/compare/4.4.1...4.5.0

Thx to let me know about naming convention,
I just learnt about updating packages (Just to fix this issue)
But changed my commit message..

> Please ideally also just cherry-pick the commit that bumped wluma in unstable using -X. It simplest to just add (or request) a backport label on the original PR which makes a bot create a backport PR automatically.

Sorry about this as well,
Will learn it and do this, moving forward..
