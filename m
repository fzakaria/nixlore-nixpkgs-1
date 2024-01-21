From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fceux: update and adopt
Date: Sun, 21 Jan 2024 01:04:37 +0000
Message-ID: <282424.c1902467227@nixpkgs.nixlore.dev>
In-Reply-To: <282424@nixpkgs.nixlore.dev>
References: <282424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282424#issuecomment-1902467227
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any other motivation for the unstable update other than that the last release is from August 2023?

Yes and no. 
My main motivation was/is to catch HEAD, indeed.

On the other hand I found at least one serious update: a memleak caused by not closing file handlers
https://github.com/TASEmulators/fceux/commit/d86c81e26effc4e401bb12ba2d871f02284e97f2

There is also updates for QT6 - but I don't know how to make this choice between QTs a smooth and elegant experience.
