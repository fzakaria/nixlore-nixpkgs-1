From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perf is potentially being miscompiled
Date: Wed, 21 Aug 2024 18:31:04 +0000
Message-ID: <282983.c2302713666@nixpkgs.nixlore.dev>
In-Reply-To: <282983@nixpkgs.nixlore.dev>
References: <282983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282983#issuecomment-2302713666
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed with GCC 13.3 on `nipkgs-unstable`, but 24.05 is still on GCC 13.2. Closing this because of low activity. Please reopen if you need a backport.
