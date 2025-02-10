From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Mon, 10 Feb 2025 10:47:21 +0000
Message-ID: <330708.c2647612151@nixpkgs.nixlore.dev>
In-Reply-To: <330708@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#issuecomment-2647612151
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @/xzfc , thank you for implementing this. I tried to use the alias groups, but it did not work. I just wanted to know if it worked for you. Since from the docs these environment vars should only work for the docker image.

@beardhatcode - The docs are correct in that for regular manual installations of Collabora Online the alias groups would not work ... however that's controlled by the `--use-env-vars` flag which is present in `ExecStart`, so the environment variables should be respected here.

Relevant PRs are maybe https://github.com/CollaboraOnline/online/pull/7160/files and https://github.com/CollaboraOnline/online/pull/10379
