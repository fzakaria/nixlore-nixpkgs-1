From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oprofile: fix build with gcc14
Date: Tue, 25 Mar 2025 03:43:31 +0000
Message-ID: <392898.rc2011243225@nixpkgs.nixlore.dev>
In-Reply-To: <392898.patch.aa1a1e0fb707@nixpkgs.nixlore.dev>
References: <392898@nixpkgs.nixlore.dev> <392898.patch.aa1a1e0fb707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392898#discussion_r2011243225
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/oprofile/fix-autoconf-detection-of-perf_events.patch b/pkgs/development/tools/profiling/oprofile/fix-autoconf-detection-of-perf_events.patch

I like these solutions way better than just silencing the warnings!
