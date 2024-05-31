From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.9.1 -> 4.10
Date: Fri, 31 May 2024 13:01:42 +0000
Message-ID: <315714.c2142093601@nixpkgs.nixlore.dev>
In-Reply-To: <315714@nixpkgs.nixlore.dev>
References: <315714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315714#issuecomment-2142093601
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh oops - my bad. Looking at this again today, I was wrong about using `nativeCheckInputs` for `doctest`. We should be using `checkInputs`. Then we can enable `strictDeps = true` to enforce strict separation between each type of input.

I'll just push those changes myself to avoid another back and forth on the code review. Then this should be good to merge once all the checks are green!
