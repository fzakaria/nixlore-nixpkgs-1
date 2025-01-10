From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test
Date: Fri, 10 Jan 2025 23:51:22 +0000
Message-ID: <371915.c2584925304@nixpkgs.nixlore.dev>
In-Reply-To: <371915@nixpkgs.nixlore.dev>
References: <371915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371915#issuecomment-2584925304
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Broke many downstream packages previously.

Has this been seen in the current `staging-next` cycle? AFAICT the change in the original PR was purely prophylactic, and I suspect that the `.pc` might not work due to the same changes that have required CMake fixes in the Facebook packages. If we don’t have evidence of packages needing this I’d prefer to follow upstream and leave it out.
