From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Changes to build GHC 9.8 (and HLS) on `aarch64-darwin`
Date: Tue, 12 Dec 2023 22:23:56 +0000
Message-ID: <273710.r1778536622@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710#pullrequestreview-1778536622
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you so much! This was certainly quite some work and I am super grateful.

I agree with @sternenseemann’s feedback. 

I noticed that quite a few of the packages you are fixing are not actually used by hls, but that’s not a problem. It will be helpful in the future, once hls supports more plugins.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
