From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: 2022-final -> 2023.202411
Date: Sat, 27 Jan 2024 10:40:19 +0000
Message-ID: <281054.c1913111015@nixpkgs.nixlore.dev>
In-Reply-To: <281054@nixpkgs.nixlore.dev>
References: <281054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281054#issuecomment-1913111015
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed auctex and blahtexml, and the missing output issue should have disappeared after rebasing to master.
 
> ```
> error: opening directory '/nix/store/3mbcjxm62v15nb4f8k1m390svb02hip1-quizztex.r68823.tar.xz': Too many open files
> ```

Not sure about what to do for this one, though, that is a sandbox issue.
