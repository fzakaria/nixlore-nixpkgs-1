From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: 1.0.1 -> 1.1.0
Date: Tue, 10 Sep 2024 10:45:18 +0000
Message-ID: <340978.r2292070029@nixpkgs.nixlore.dev>
In-Reply-To: <340978@nixpkgs.nixlore.dev>
References: <340978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340978#pullrequestreview-2292070029
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Wow, that went very fast from upstream release to nixpkgs PR.  <3

Update seems trivial, builds locally and `virgl_test_server` ran w/o error, though I did not comprehensively test this.  Might be worth writing a NixOS test, but this is way out-of-scope for this PR.

Reviewed-by: nicoonoclaste <nicoonoclaste@users.noreply.github.com>
