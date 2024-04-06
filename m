From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onnxruntime
Date: Sat, 06 Apr 2024 18:24:08 +0000
Message-ID: <301949.c2041160037@nixpkgs.nixlore.dev>
In-Reply-To: <301949@nixpkgs.nixlore.dev>
References: <301949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301949#issuecomment-2041160037
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you as well, I removed building the tests and fixed the gtest issue, so I'm going to submit a PR for those in the near future.

I'm still working on tweaking the build parameters so that it can be built without requiring beastly hardware in a reasonable amount of time. If you can spare the time, I'd appreciate if you could try [this branch](https://github.com/autrimpo/nixpkgs/tree/python-onnxruntime-cuda) and report how it works for you. You should be able to use at least some parallelism (I suggest starting with `--cores 8`) for a faster build.
