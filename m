From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: fix typo in darwin build steps
Date: Tue, 14 Jan 2025 18:05:09 +0000
Message-ID: <348045.c2590748763@nixpkgs.nixlore.dev>
In-Reply-To: <348045@nixpkgs.nixlore.dev>
References: <348045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348045#issuecomment-2590748763
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman: Would it be possible to backport this to 24.11 (pinging you since you merged this, hope that is ok)? I think that would unbrick sioyek on Darwin, since #367206 got also backported to 24.11.
