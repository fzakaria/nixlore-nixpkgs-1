From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Wed, 22 Jan 2025 11:21:14 +0000
Message-ID: <375175.c2606974296@nixpkgs.nixlore.dev>
In-Reply-To: <375175@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#issuecomment-2606974296
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the build log for darwin: https://github.com/twesterhout/quick-ci-experiments/actions/runs/12888827983/job/35934639711

> Are you building with the sandbox enabled ?

I think so. It's the default isn't it?


Do you happen to have any more info about the failure? Just to see whether it's a legitimate failure or something weird in the test (in which case we should just disable this test).
