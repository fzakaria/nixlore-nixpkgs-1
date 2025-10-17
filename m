From: "nagapraneethk" <nagapraneethk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate various Python packages pinned to pre-2020 unstable commits
Date: Fri, 17 Oct 2025 17:14:47 +0000
Message-ID: <410837.c3416410857@nixpkgs.nixlore.dev>
In-Reply-To: <410837@nixpkgs.nixlore.dev>
References: <410837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410837#issuecomment-3416410857
X-GitHub-Login: nagapraneethk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working on `random-user-agent`. Opened #452990 to remove it (no version 1.0.2 exists on PyPI, package abandoned in 2018). 

Will follow up with a separate PR to fix the reverse dependency `conkeyscan`.
