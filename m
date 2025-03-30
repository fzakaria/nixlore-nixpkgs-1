From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: set rundir deterministically for reproducible builds
Date: Sun, 30 Mar 2025 09:41:52 +0000
Message-ID: <394335.c2764475443@nixpkgs.nixlore.dev>
In-Reply-To: <394335@nixpkgs.nixlore.dev>
References: <394335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394335#issuecomment-2764475443
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I agree with the reproducible build effort, isn't this change going to break darwin/BSD platforms, given the upstream code comment `darwin and BSDs do not have /run, maybe others`?

hmm... thinking about this now, that was the reason for the check in the first place 🤔. I would have said we should create it if it doesn't exists but both /run and /var/run are system-managed. How can we then achieve reproducibility in this case @raboof, @bjornfor any ideas 🤔 

Please forgive my many questions, I'm learning as I go.
