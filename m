From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Thu, 27 Mar 2025 11:36:53 +0000
Message-ID: <379534.c2757727861@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2757727861
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue [in this run](https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14104317074/job/39507275729), was trying to build only `androidenv.test-suite` and `android-studio-full`, it failed halfway to `androidenv.test-suite` due to insufficient space. (turns out 128 GB is not enough! yeah I am not running that locally)

I will start another run with just `android-studio-full`, I won't find time to run this locally unfortunately.

EDIT: [nor 253GB is enough](https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14104317074/job/39507277119) on `aarch64-darwin`
