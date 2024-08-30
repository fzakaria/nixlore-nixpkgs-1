From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 30 Aug 2024 15:07:12 +0000
Message-ID: <338264.c2321553640@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2321553640
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the reason to have this as a separate package just getting fetching to work properly? If that can be solved it seems better to update the main Bazel package rather than carrying around multiple versions indefinitely.

Nits:

* Package name should be `bazel_7_3`.
* Commit message subject should be `bazel_7_3: init at 7.3.0`, or `bazel: 7.1.2 -> 7.3.0` if it gets merged in (that way ofborg will build it in CI).
