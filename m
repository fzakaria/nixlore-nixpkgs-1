From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Thu, 10 Apr 2025 17:41:02 +0000
Message-ID: <397213.r2757725965@nixpkgs.nixlore.dev>
In-Reply-To: <397213@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#pullrequestreview-2757725965
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `by-name` change looks good to me, it builds. Though I am not sure what this PR is fixing exactly. Packages on Hydra build just fine?
https://hydra.nixos.org/job/nixpkgs/trunk/asitop.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/asitop.aarch64-darwin
