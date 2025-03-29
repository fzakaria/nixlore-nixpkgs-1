From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: set rundir deterministically for reproducible builds
Date: Sat, 29 Mar 2025 17:44:07 +0000
Message-ID: <394335.c2763880461@nixpkgs.nixlore.dev>
In-Reply-To: <394335@nixpkgs.nixlore.dev>
References: <394335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394335#issuecomment-2763880461
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree with the reproducible build effort, isn't this change going to break darwin/BSD platforms, given the upstream code comment `darwin and BSDs do not have /run, maybe others`?
