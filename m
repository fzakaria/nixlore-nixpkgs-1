From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Tue, 23 Dec 2025 17:00:26 +0000
Message-ID: <338267.c3687339842@nixpkgs.nixlore.dev>
In-Reply-To: <338267@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#issuecomment-3687339842
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now optimised this as far as I think is reasonably possible. Performance is still a bit worse than before, but much better now. Check the [automatic performance report](https://github.com/NixOS/nixpkgs/actions/runs/20466544518?pr=338267#summary-58811922543) for details.

I've also adjusted the error messages slightly, while making sure that the tests still pass.

Now the only thing that's left imo are:
- Clean up the code and address some TODOs
- Make sure RFC 127 actually works out well in practice, not sure if that was ever done before
