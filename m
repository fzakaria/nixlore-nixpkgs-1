From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: build with netgen enabled (fixes #382847)
Date: Mon, 19 May 2025 11:38:44 +0000
Message-ID: <408577.c2890688866@nixpkgs.nixlore.dev>
In-Reply-To: <408577@nixpkgs.nixlore.dev>
References: <408577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408577#issuecomment-2890688866
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the credit! It's not necessary to use the commit, though, it's not formatted right for nixpkgs anyway. Plus it's clear from the followups that I missed several things. Thanks for following up on this bug!

Most of this will still be necessary with an update to 1.0.1.

I'm not a nixpkgs developer either, but I think the title of this PR should be a bit different. Something like "freecad: build with netgen enabled (#382847)" would likely be appropriate. I'd probably squash all the commits into one commit with the same title, too. Take a look at some recent commits to the repo to see the general idea.
