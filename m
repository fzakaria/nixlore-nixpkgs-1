From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: fix symlink
Date: Wed, 28 May 2025 11:56:39 +0000
Message-ID: <407382.c2916032416@nixpkgs.nixlore.dev>
In-Reply-To: <407382@nixpkgs.nixlore.dev>
References: <407382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407382#issuecomment-2916032416
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand correctly, all the services using `L` are having this problem?

Hi,

I sincerely prefer not to merge this PR because I think it's better to use `L` rather than `ln -sf`.
But the problem is that the expected behavior isn't the correct one, and I don't know if this is normal or a problem with the `L` implementation.

Best Regards
