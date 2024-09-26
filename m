From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Thu, 26 Sep 2024 07:10:58 +0000
Message-ID: <339197.c2376111316@nixpkgs.nixlore.dev>
In-Reply-To: <339197@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2376111316
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rollf the merge conflict is not a mistake. I was because someone did a change that changed `stdenv.isLinux -> stdenv.hostPlatform.isLinux`, and then Git wasn't sure whether to delete these now new lines or not. I wanted to check that locally, and while I was there I fixed the conflict and force pushed. Please remind me again tomorrow to merge this when CI is green.
