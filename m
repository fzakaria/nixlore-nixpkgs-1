From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildFlutterApplication: prevent conflicting app directories
Date: Fri, 25 Oct 2024 16:02:39 +0000
Message-ID: <345404.c2438210128@nixpkgs.nixlore.dev>
In-Reply-To: <345404@nixpkgs.nixlore.dev>
References: <345404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345404#issuecomment-2438210128
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd consider it trivial, if people see the error then they'd check the files and see what's wrong. Let's see what @FlafyDev thinks.

Sorry for the late response, I didn't mean to stall this. I don't really mind either way, but `$pname` does feel more intuitive to me. Mostly because nothing else in the $out directory is versioned anyway.
