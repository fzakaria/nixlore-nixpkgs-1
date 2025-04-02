From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_`bat-extras`_2024.07.10_=E2=86=92_3860f0f?=
Date: Wed, 02 Apr 2025 19:53:11 +0000
Message-ID: <395166.c2773580131@nixpkgs.nixlore.dev>
In-Reply-To: <395166@nixpkgs.nixlore.dev>
References: <395166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395166#issuecomment-2773580131
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last release was 7 months ago, last month they added 1 feature: [batpipe nushell detection](https://github.com/eth-p/bat-extras/commit/a0d3a9bd63b14f606497b7ab02b53a84113283e4)... They did add tests for this though, but they [fail in CI due to nushell not being installed in the test environment](https://github.com/eth-p/bat-extras/actions/runs/13468911013/job/37639810739#step:4:75)....

So I guess until they fix these things and create a release a bump in nixpkgs wouldn't make much sense? (except for that august 2024 update?)
