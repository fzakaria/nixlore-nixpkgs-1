From: "debrouxl" <debrouxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilp: init at 1.18
Date: Sat, 30 Nov 2024 16:40:56 +0000
Message-ID: <359950.c2509032241@nixpkgs.nixlore.dev>
In-Reply-To: <359950@nixpkgs.nixlore.dev>
References: <359950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359950#issuecomment-2509032241
X-GitHub-Login: debrouxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the bulk of the work porting the code of TILP to GTK+3 in 2013-2014. However, this work has always remained on a non-default branch, and apart from the secondary computer where I did that porting and initial testing work, I kept using the GTK+2 version myself, because of the historic Windows build.
Now that Linux distros are removing GTK+2, and a new Windows build is being improved, I should just finish integrating the GTK+3 work to the main branch, and use the GTK+3 version myself.
