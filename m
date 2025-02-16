From: "cherryman" <cherryman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: support aarch64-{darwin,linux}, x86_64-darwin
Date: Sun, 16 Feb 2025 17:49:12 +0000
Message-ID: <371232.c2661544848@nixpkgs.nixlore.dev>
In-Reply-To: <371232@nixpkgs.nixlore.dev>
References: <371232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371232#issuecomment-2661544848
X-GitHub-Login: cherryman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzx9 thanks for the review! while i was at it, thought i'd add the remaining systems. i tested the platforms through github actions, you can see the output at

https://github.com/cherryman/nixpkgs-test/actions/runs/13357298515/job/37301804999?pr=3

which runs

https://github.com/cherryman/nixpkgs-test/pull/3/files#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0R36-R37

testing revision `8f2d45e4191cd6fb8daf748bd5b04c5361393f7a`, i.e. this pr. hope that's enough.
