From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Sun, 10 Aug 2025 13:44:10 +0000
Message-ID: <425216.c3172642829@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3172642829
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are probably multiple approaches. I would probably prefer not to have to parse `JobName`s and make assumptions about how the jobs relate to Nixpkgs attributes (though you can in practice). In theory, just using the jobset is the simplest and most correct solution (see also https://github.com/nix-community/nix-eval-jobs/issues/376).

Currently not sure what approach to take, everything seems a little dissatisfactory at the moment. Also, I'm not really motivated to go down any of these rabbit holes at the moment.
