From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mercurial: 6.7.4 -> 6.8
Date: Tue, 09 Jul 2024 14:50:04 +0000
Message-ID: <325603.c2217933734@nixpkgs.nixlore.dev>
In-Reply-To: <325603@nixpkgs.nixlore.dev>
References: <325603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325603#issuecomment-2217933734
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failures seem to be related to Python 3.12 and missing distutils in the test environment.

Upsteam issue: https://bz.mercurial-scm.org/show_bug.cgi?id=6887
