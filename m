From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-modules: customisable Python package
Date: Thu, 10 Apr 2025 14:45:14 +0000
Message-ID: <395215.c2793963790@nixpkgs.nixlore.dev>
In-Reply-To: <395215@nixpkgs.nixlore.dev>
References: <395215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395215#issuecomment-2793963790
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way I could suggest is to customize the `python3` arg of it, but it's prolly quite tedious and won't solve the problem, when you want to override the `mathplotlib` for `PyPlot` separately from the one for `PythonPlot`.
