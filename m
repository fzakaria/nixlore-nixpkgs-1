From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lttng-tools
Date: Wed, 02 Jul 2025 05:49:01 +0000
Message-ID: <420795.c3026538285@nixpkgs.nixlore.dev>
In-Reply-To: <420795@nixpkgs.nixlore.dev>
References: <420795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420795#issuecomment-3026538285
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisected to e258dc4b328fae867ff6db8876c31b5dc707ac79 ("libxml2: 2.13.8 -> 2.14.3") as the first bad commit.
