From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update-python-libraries: migrate git revs to tag
Date: Tue, 24 Dec 2024 07:30:44 +0000
Message-ID: <362222.c2560773799@nixpkgs.nixlore.dev>
In-Reply-To: <362222@nixpkgs.nixlore.dev>
References: <362222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362222#issuecomment-2560773799
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good time to stop doing that; you shouldn't assume anything about src other than that it's a path.

You might need to switch between rev and tag on updates or users may override src with anything they like.

Depending on src's internals feels like a layer violation to me.
