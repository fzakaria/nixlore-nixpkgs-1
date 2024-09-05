From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: fix makeWrapper invocation
Date: Thu, 05 Sep 2024 20:39:23 +0000
Message-ID: <339734.c2332591387@nixpkgs.nixlore.dev>
In-Reply-To: <339734@nixpkgs.nixlore.dev>
References: <339734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339734#issuecomment-2332591387
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor i had the same issue when I tried; i had to add weird quoting to fix it but it wasn't sure if the final command line arg is what i wanted.

I think this is simpler in the long run.
