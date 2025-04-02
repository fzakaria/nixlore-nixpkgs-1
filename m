From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: rename to signal-desktop-bin
Date: Wed, 02 Apr 2025 09:21:05 +0000
Message-ID: <395301.r2735603882@nixpkgs.nixlore.dev>
In-Reply-To: <395301@nixpkgs.nixlore.dev>
References: <395301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395301#pullrequestreview-2735603882
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to test if changing from `signal-desktop-bin` to `signal-source` affects message history on devices where `signal-desktop-bin` was previously installed.
