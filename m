From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: 0.48.0 -> 0.51.0
Date: Tue, 02 Apr 2024 13:34:02 +0000
Message-ID: <279591.c2032060139@nixpkgs.nixlore.dev>
In-Reply-To: <279591@nixpkgs.nixlore.dev>
References: <279591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279591#issuecomment-2032060139
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are also 289 tests in total on my machine. I even have one more failure than in ofborg's log. If the tests are flaky in general, let's set `doCheck = false;` and merge this.
