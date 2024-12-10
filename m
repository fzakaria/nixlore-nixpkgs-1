From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 10 Dec 2024 20:32:43 +0000
Message-ID: <335647.c2532825519@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#issuecomment-2532825519
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900, the PRs done with the old sed-based script were definitely too low quality. We paused any merges of changes produced with that tool.

So please do not count those initial failures as being part of this one.

The new script that Felix uses in this PR is subject to time-of-script-run issues, where unless there is a merge conflict (not guaranteed) things like https://github.com/NixOS/nixpkgs/pull/363775 are possible.

On a personal note, I find the characterization of one quickly fixed defect across ~1,000 LOC change as an "explosion" to be unkind. You yourself have made many defects, merged them to master, then fixed them. That's good. Please don't harangue others for behavior you engage in.

I'm all ears for a testing strategy that produces fewer defects, that is actually able to be run by humans without a build lab. It's certainly not my intention to check in code that causes defects.
