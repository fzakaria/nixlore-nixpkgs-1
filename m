From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 17.2.9 -> 17.3.6
Date: Thu, 24 Oct 2024 12:22:40 +0000
Message-ID: <350915.c2435145698@nixpkgs.nixlore.dev>
In-Reply-To: <350915@nixpkgs.nixlore.dev>
References: <350915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350915#issuecomment-2435145698
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitaly really wants to have its git built with the `install-bundled-git` target instead, but that's not very palatable... I'm also unsure whether the dependency tracking will succeed with the bundled binaries embedded in the gitaly binary, but _probably_... 

Definitely WIP
