From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] slurm: 23.02.6.1 -> 23.11.0.1
Date: Thu, 14 Dec 2023 08:30:34 +0000
Message-ID: <271865.r1781288908@nixpkgs.nixlore.dev>
In-Reply-To: <271865@nixpkgs.nixlore.dev>
References: <271865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271865#pullrequestreview-1781288908
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MAXPATHLEN is available when adding
#include <sys/param.h>

What's the difference between MAXPATHLEN and PATH_MAX?
