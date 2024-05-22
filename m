From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: drop slirp4netns which has been replaced by passt
Date: Wed, 22 May 2024 13:24:21 +0000
Message-ID: <313670.c2124792369@nixpkgs.nixlore.dev>
In-Reply-To: <313670@nixpkgs.nixlore.dev>
References: <313670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313670#issuecomment-2124792369
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`slirp4netns` function argument should be removed too, as it is not used anywhere anymore.
