From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Tue, 19 Mar 2024 15:14:56 +0000
Message-ID: <293838.c2007462673@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2007462673
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A pointer for an eye-candy webpage showing the files unpacked in the CVS? This is just eyecandy.
> 
> 1. issue trackers exist outside of the source tree.  they are not viewable via a git clone, but nearly every git forge links them from the repo page.

Therefore you do not want the source code repository, you want a very specific eyecandy. You are naming it in a misleading way - and arguing for it in a misleading way too.

The "issue tracker" of Linux kernel is a freaking mailing list. Indeed many projects still use them - hell, SourceHut was created a decade ago and they use mailing lists!

Is a mailing list an acceptable value for the `meta.eyecandySite` you call "repository"? (Don't worry, many of them have HTML-rendered, HTTP-reachable backups...) 

> 2. cloning the entirety of a large project when all you want is a quick glance at a single file is a waste of time, bandwidth, and disk space.

`fetchgit` does this and no one complained.

Also, git allows capturing a single file since at least 1.8.

> 
> making drastic changes to the culture of every open source project is a lot harder than adding a few lines of code.

Like making all of them using GitHub exclusively?
