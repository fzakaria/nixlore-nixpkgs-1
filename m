From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option maxCpuCores to limit cpu-usage per backup-job
Date: Sun, 26 May 2024 00:49:46 +0000
Message-ID: <314668.c2131827064@nixpkgs.nixlore.dev>
In-Reply-To: <314668@nixpkgs.nixlore.dev>
References: <314668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314668#issuecomment-2131827064
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, I see that this will work - but it's not very intuitive/good UX especially for new users. What about renaming `rcloneConfig` to `environment` or `Config` and keeping infos to specify backend e.g. rcloneConfig or GOMAXPROCS there to limit max cpu cores?

I also tried searching for the environment-variable with language-nix through github (user-configs, https://github.com/search?q=GOMAXPROCS+language%3ANix&type=code) so it might not be popular or do I have another issue if my fan goes crazy while restic is running?
