From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] bcachefs in NixOS
Date: Tue, 12 Dec 2023 09:08:15 +0000
Message-ID: <269580.c1851581932@nixpkgs.nixlore.dev>
In-Reply-To: <269580@nixpkgs.nixlore.dev>
References: <269580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269580#issuecomment-1851581932
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``linux_testing_bcachefs`` is broken on ``release-23.11`` and ``master`` with no clear way to fix either.
Unless we find a way to fix the kernel on ``release-23.11``, we honestly may want to backport #268394.
