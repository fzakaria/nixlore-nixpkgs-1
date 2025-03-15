From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-tod: 1.90.7+git20210222+tod1 -> 1.94.9+tod1
Date: Sat, 15 Mar 2025 20:11:57 +0000
Message-ID: <388905.c2726979364@nixpkgs.nixlore.dev>
In-Reply-To: <388905@nixpkgs.nixlore.dev>
References: <388905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388905#issuecomment-2726979364
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks build for `libfprint-2-tod1-vfs0090` to keep readability I don't post the logs here, as I alreade added them in #390101 in the "Additional Context" section.

Thanks! I have updated the PR to mark `libfprint-2-tod1-vfs0090` as broken. Upstream hasn't updated since 2020, so unless someone updates it, it seems left behind by the fprint ecosystem.
