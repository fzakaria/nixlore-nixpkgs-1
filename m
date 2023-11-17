From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Fri, 17 Nov 2023 15:58:42 +0000
Message-ID: <267640.c1816683000@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1816683000
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure I am getting the context correct. Are you against dropping the linux kernel bcachefs package from the next release?

not necessarily. what I am against is having this conversation 3 days before branch-off ...

> This kernel won't receive any updates eventually

... and the sense of urgency conveyed by sentences like this is the exact reason for that: This makes it way too easy to make mistakes and pile on even more work / create delays / destroy data of member who would otherwise be able to help with hydra failures.
