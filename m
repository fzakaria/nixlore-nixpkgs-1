From: "joshuakb2" <joshuakb2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: use ssh instead of rsh.
Date: Wed, 09 Oct 2024 22:34:59 +0000
Message-ID: <347374.c2403542935@nixpkgs.nixlore.dev>
In-Reply-To: <347374@nixpkgs.nixlore.dev>
References: <347374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347374#issuecomment-2403542935
X-GitHub-Login: joshuakb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I was able to get the existing build of cvs from nixpkgs to use SSH by setting CVS_RSH=ssh in my environment at runtime. Before creating this pull request, I tried each of the 3 methods you suggested and none of them worked.

Just because it's possible to make it work doesn't mean it makes sense to require an extra environment variable be defined just so that cvs will behave the way its own authors describe.

I've just migrated my work computer from Ubuntu to NixOS. Ubuntu's cvs package does not attempt to use rsh.
