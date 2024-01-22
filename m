From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: fix build due to deprecated C stdint import in vendored dependency
Date: Mon, 22 Jan 2024 20:33:09 +0000
Message-ID: <281918.c1904759109@nixpkgs.nixlore.dev>
In-Reply-To: <281918@nixpkgs.nixlore.dev>
References: <281918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281918#issuecomment-1904759109
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did as you suggested in 5ff0ef514f4a5f69213f933b54474bc83f231bd6.

I was actually quite puzzled by the error you posted (I don't run darwin and never saw this error) until I re-read your initial comment on the patches:
> Darwin seems to require at least one more patch as well.

I tried to make sure the comment above the substitution reflects that this build isn't deterministic between platforms, hoping that it might help avoid confusion in case someone tries to clean it up too early without checking all builds.
