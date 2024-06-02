From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavebox: 10.124.17-2 -> 10.126.14-2
Date: Sun, 02 Jun 2024 11:58:44 +0000
Message-ID: <310157.r2092284203@nixpkgs.nixlore.dev>
In-Reply-To: <310157@nixpkgs.nixlore.dev>
References: <310157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310157#pullrequestreview-2092284203
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Testing on NixOS 24.05 results in wavebox segfaulting. This appears to be due to incorrectly wrapping Qt5.

I have an updated package of Wavebox that bumps the version and also cleans up the toolkits.

```text
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[0602/125647.932703:ERROR:process_memory_range.cc(75)] read out of range
fish: Job 1, 'wavebox' terminated by signal SIGABRT (Abort)
```
