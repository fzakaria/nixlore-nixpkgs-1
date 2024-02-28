From: "Mellowchan" <Mellowchan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: unstable-2023-10-31 -> 0-unstable-2024-02-24
Date: Wed, 28 Feb 2024 19:18:08 +0000
Message-ID: <290962.c1969681073@nixpkgs.nixlore.dev>
In-Reply-To: <290962@nixpkgs.nixlore.dev>
References: <290962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290962#issuecomment-1969681073
X-GitHub-Login: Mellowchan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update was not tested properly. 
The service is trying to start _searx-run_  and it fails but the actual name of the executable is _searxng-run_
