From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openusd: Initial support for x86_64 darwin
Date: Fri, 23 Feb 2024 09:34:11 +0000
Message-ID: <290746.c1960997773@nixpkgs.nixlore.dev>
In-Reply-To: <290746@nixpkgs.nixlore.dev>
References: <290746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290746#issuecomment-1960997773
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit surprised by the commit message. It's not really limited to python311, right, so my intuition would be to make it `python3.pkgs.openusd` or `python3Packages.openusd`, but it seems to be common practice here, so I don't think it matters.

Yeah this should totally work with other python versions, I was just not sure what the right thing to do was in order for the CI jobs to trigger, so I guessed.
