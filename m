From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdiskmark: 3.0.0 -> 3.1.4
Date: Mon, 12 Feb 2024 16:52:10 +0000
Message-ID: <288153.c1939136394@nixpkgs.nixlore.dev>
In-Reply-To: <288153@nixpkgs.nixlore.dev>
References: <288153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288153#issuecomment-1939136394
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old version asked for password, then ran as root (and worked). The new version doesn't ask for password and fails with "Benchmark failed" and error `The name dev.jonmagon.kdiskmark.helperinterface was not provided by any .service files` when trying to run a benchmark.
