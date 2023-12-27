From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix source download
Date: Wed, 27 Dec 2023 15:22:36 +0000
Message-ID: <277063.c1870402679@nixpkgs.nixlore.dev>
In-Reply-To: <277063@nixpkgs.nixlore.dev>
References: <277063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277063#issuecomment-1870402679
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't this imply larger rebuilds?

i think for master and current releases that seems fine, the change can go to staging. no idea for the EOL branches. preference would be also for github but if that's a problem because of rebuilds and lack of staging, archive.org is better than 404-ing, and the hash matches, so maybe just a comment with a github pointer. I don't see a policy to changes on EOL branches, this change seems fine to me tho.
