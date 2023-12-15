From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cope` produces deprecated errors about Perl's `given` and `when` keywords
Date: Fri, 15 Dec 2023 04:14:15 +0000
Message-ID: <274352.c1857248216@nixpkgs.nixlore.dev>
In-Reply-To: <274352@nixpkgs.nixlore.dev>
References: <274352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274352#issuecomment-1857248216
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, xvybihal cope's fork and the ones he forked from removed `Makefile.PL` and replaced it with an RPM build spec... so those repos break when trying to build them for NixOS.

I cherry picked his commit and applied it on top of @lotrfan's last commit in another fork... messy, but it works.
