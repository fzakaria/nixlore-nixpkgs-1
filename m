From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mne: use pytest-cov-stub
Date: Tue, 06 May 2025 01:18:11 +0000
Message-ID: <404493.c2852907535@nixpkgs.nixlore.dev>
In-Reply-To: <404493@nixpkgs.nixlore.dev>
References: <404493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404493#issuecomment-2852907535
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think these darwin builds OOMed on community builder. The package test suite is overall very heavy (unnecessarily?) I think it's fine to merge without re-running these because we know it's not because of the cov stub.
