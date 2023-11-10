From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Fri, 10 Nov 2023 15:02:29 +0000
Message-ID: <266635.c1805897933@nixpkgs.nixlore.dev>
In-Reply-To: <266635@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#issuecomment-1805897933
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rb2k I'm still working on some things. Currently I'm trying to figure out how I can make the Python bindings of libdnf importable by Python, that doesn't seem to work yet. I'm also looking into the dnf4 plugins...

> `error: attribute 'tests' in selection path 'libdnf.passthru.tests' not found`

Not sure if this is a problem, the test is marked as skipped.
