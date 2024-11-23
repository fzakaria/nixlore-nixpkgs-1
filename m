From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix flaky test
Date: Sat, 23 Nov 2024 17:16:07 +0000
Message-ID: <358227.c2495545757@nixpkgs.nixlore.dev>
In-Reply-To: <358227@nixpkgs.nixlore.dev>
References: <358227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358227#issuecomment-2495545757
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's caused by https://github.com/nodejs/node/issues/54918 (and my guess is that it is), increasing the timeout won't help.
