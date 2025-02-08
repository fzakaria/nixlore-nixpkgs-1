From: "YooLc" <YooLc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishu: fix broken symlink to libcurl.so
Date: Sat, 08 Feb 2025 03:03:28 +0000
Message-ID: <380267.c2644454301@nixpkgs.nixlore.dev>
In-Reply-To: <380267@nixpkgs.nixlore.dev>
References: <380267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380267#issuecomment-2644454301
X-GitHub-Login: YooLc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I found that the latest `feishu` package (7.32.11) no longer contains `libcurl.so`, I think we can just delete the line that creates the symlink
