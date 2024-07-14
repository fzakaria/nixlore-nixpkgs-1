From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pjsip: fix build on python 3.12
Date: Sun, 14 Jul 2024 18:27:36 +0000
Message-ID: <325827.c2227444061@nixpkgs.nixlore.dev>
In-Reply-To: <325827@nixpkgs.nixlore.dev>
References: <325827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325827#issuecomment-2227444061
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why with python 3.12 the python files are installed to `lib/python3.12/site-packages/pjsua2-2.14.1-py3.12-linux-x86_64.egg`. It's fixed.
