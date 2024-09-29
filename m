From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: fix missing Gnome launcher icon
Date: Sun, 29 Sep 2024 19:17:52 +0000
Message-ID: <345187.c2381565179@nixpkgs.nixlore.dev>
In-Reply-To: <345187@nixpkgs.nixlore.dev>
References: <345187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345187#issuecomment-2381565179
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after some further testing, I am now getting the GnuCash icon appearing in the app launcher without the .desktop file being marked as executable. I was _sure_ I'd tested fairly extensively and it seemed to be necessary, but clearly my testing wasn't extensive enough. My best guess is that I got confused by Gnome not refreshing the application list when I thought it would.

So I think this PR is unnecessary. Apologies for the noise and confusion!
