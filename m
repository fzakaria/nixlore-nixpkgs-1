From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfuse: Use fuse3 instead of fuse
Date: Sat, 14 Sep 2024 10:03:20 +0000
Message-ID: <340410.c2350937802@nixpkgs.nixlore.dev>
In-Reply-To: <340410@nixpkgs.nixlore.dev>
References: <340410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340410#issuecomment-2350937802
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings ! 

`appimagekit` builds on master, and this PR breaks it. Should we pin `fuse` there ? or maybe try updating it, I didn't do any research but it looks pretty old
