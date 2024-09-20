From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Fri, 20 Sep 2024 06:52:57 +0000
Message-ID: <338470.c2362962174@nixpkgs.nixlore.dev>
In-Reply-To: <338470@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#issuecomment-2362962174
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed everything and removed the merge commit as pointed out in your last message. 

I did not manage to make `autopatchElfhook`, I'm pretty sure there would need to be some changes made to libcef so that it's more easily extensible without overriding the whole install phase, but I also don't want to mess up a hard dependency to some other programs.
