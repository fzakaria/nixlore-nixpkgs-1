From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ffmpeg: fix segfault using libx265
Date: Thu, 20 Feb 2025 10:43:59 +0000
Message-ID: <383233.c2671120097@nixpkgs.nixlore.dev>
In-Reply-To: <383233@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233#issuecomment-2671120097
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and this also needs to target staging due to rebuild count. I've confirmed the merge base of this PR is already in staging, so we can just change this.
