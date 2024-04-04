From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Thu, 04 Apr 2024 13:25:33 +0000
Message-ID: <301354.c2037220111@nixpkgs.nixlore.dev>
In-Reply-To: <301354@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#issuecomment-2037220111
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building libgit2 and libarchive on macOS 10.13 fails because of kyua having a failing test:

`utils/process/executor_pid_test:pid_wrap  ->  failed: Line 114: current != -1 no
t met  [0.012s]`
