From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: eventlet
Date: Wed, 31 Jan 2024 02:58:48 +0000
Message-ID: <272430.c1918294484@nixpkgs.nixlore.dev>
In-Reply-To: <272430@nixpkgs.nixlore.dev>
References: <272430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272430#issuecomment-1918294484
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been running into this intermittently, looks like a flaky test that only occurs on kernels 6.6 or higher. See also the comments at https://github.com/NixOS/nixpkgs/pull/281181#pullrequestreview-1822208759 or at https://github.com/NixOS/nixpkgs/pull/281318#pullrequestreview-1835548960

Should be fixed upstream in https://github.com/eventlet/eventlet/pull/905
