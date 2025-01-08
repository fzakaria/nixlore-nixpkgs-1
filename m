From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soundfile: 0.12.1 -> 0.13.1
Date: Wed, 08 Jan 2025 15:26:11 +0000
Message-ID: <371712.c2577952503@nixpkgs.nixlore.dev>
In-Reply-To: <371712@nixpkgs.nixlore.dev>
References: <371712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371712#issuecomment-2577952503
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a closer look and it seems that this is an upstream issue with `librosa` related to `soundfile==0.13.0`.

I [forked librosa](https://github.com/matthiasdotsh/librosa/tree/update-python-soundfile) and ran the tests in CI. [With soundfile==0.12.1](https://github.com/matthiasdotsh/librosa/actions/runs/12670682617/job/35312177969#step:8:324), everything works fine, but [with soundfile==0.13.0](https://github.com/matthiasdotsh/librosa/actions/runs/12670751897/job/35311071307#step:8:3294), I experience the same errors as in the Hydra build.
