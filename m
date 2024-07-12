From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix build issue introduced by texinfo 7.1 update
Date: Fri, 12 Jul 2024 05:48:36 +0000
Message-ID: <326249.c2224769123@nixpkgs.nixlore.dev>
In-Reply-To: <326249@nixpkgs.nixlore.dev>
References: <326249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326249#issuecomment-2224769123
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are absolutely right, @Atemu, this PR is not up to (my usual) standards, as I've been hastily making the changes throughout busy days. Usually PRs are tested locally on my end, yet with this PR targeting staging and my workstation taking ages to complete, I had hoped I can cut corners on this one.

The good news: peer review once again proves to be helpful!
Thanks a ton for keeping a keen and watchful eye and apologies for the sloppiness that took up and people's valuable time and attention that might've been more useful elsewhere.

I'll keep this PR a draft until my local builds succeeds, feel free to bless it out of draft mode if the changes are now as they should be and a local build/test works for you.
