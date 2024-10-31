From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.tmp.cleanOnBoot` is `false` by default, whereas user expectation is that NixOS cleans on boot (`true`).
Date: Thu, 31 Oct 2024 00:09:09 +0000
Message-ID: <336089.c2448707467@nixpkgs.nixlore.dev>
In-Reply-To: <336089@nixpkgs.nixlore.dev>
References: <336089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336089#issuecomment-2448707467
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above draft PR has some good reasonings why /tmp on a tmpfs works better than cleaning boot on every boot cycle. Closing this for now.
