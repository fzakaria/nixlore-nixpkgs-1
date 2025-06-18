From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.53.3 -> 3.4.0
Date: Wed, 18 Jun 2025 15:16:14 +0000
Message-ID: <417877.c2984649766@nixpkgs.nixlore.dev>
In-Reply-To: <417877@nixpkgs.nixlore.dev>
References: <417877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417877#issuecomment-2984649766
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For v2 of go-mockery I couldn't get the tests to run successfully, it was creating mocks in a nested folder rather than recognizing the repo as the root of the go project.
Also for the version check it was having trouble finding HOME & setting it to a tmpdir or trying to avoid that part of the code didn't seem to work :/
