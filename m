From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-24.05] github-runner: 2.317.0 -> 2.319.1
Date: Sat, 17 Aug 2024 16:20:05 +0000
Message-ID: <333767.c2294904195@nixpkgs.nixlore.dev>
In-Reply-To: <333767@nixpkgs.nixlore.dev>
References: <333767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333767#issuecomment-2294904195
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone reviewing, note the failed job is not a hard fail:

> Note this should not necessarily be treated as a hard fail, but a reviewer's attention should be drawn to it and github actions have no way of doing that but to raise a 'failure'

I think it is because I used the words "[Adapted from] cherry picked" in my commit message.
