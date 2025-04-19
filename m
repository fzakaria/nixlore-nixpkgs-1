From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reddit-tui: init at 0.3.4
Date: Sat, 19 Apr 2025 13:08:48 +0000
Message-ID: <397162.c2816701165@nixpkgs.nixlore.dev>
In-Reply-To: <397162@nixpkgs.nixlore.dev>
References: <397162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397162#issuecomment-2816701165
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this seems to be the same errror is the one in the tests. The author of the package suspects thats because of throttling on reddits side. Can you try adding configuration [like this](https://github.com/tonymajestro/reddit-tui#configuration-files) to use the redlib backend? If that works its not an issue with the packaging. 

Although that would opens the question whether or not it is reasonable to package this in the first place. Or maybe it should be wrapped to always point to the redlib backend. I am not sure.
