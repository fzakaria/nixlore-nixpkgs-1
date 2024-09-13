From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.9.1 -> 8.10.1
Date: Fri, 13 Sep 2024 00:15:10 +0000
Message-ID: <341259.r2301612796@nixpkgs.nixlore.dev>
In-Reply-To: <341259@nixpkgs.nixlore.dev>
References: <341259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341259#pullrequestreview-2301612796
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> error: build of '/nix/store/8jrwjg17bvj2l5c2a9gcbqhj9pb9zck3-python3.12-pycurl-7.45.3.drv', '/nix/store/xsbzlq11jp522yq73n6mfyjb24bbxp8q-curlpp-0.8.1.drv' failed

Seems like pycurl / curlpp break after this upgrade as reported on 

https://github.com/NixOS/nixpkgs/pull/341259/checks?check_run_id=30041473910
