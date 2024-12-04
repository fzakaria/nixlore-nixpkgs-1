From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 22:09:36 +0000
Message-ID: <361573.c2518661918@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2518661918
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see how [marking old Kernels as insecure] helps

Folks keep asking for it :man_shrugging:. I think the biggest argument against it is that unless we align on keeping it around as insecure for at least as long as it’s the latest ZFS, there may still be misalignment and folks end up in the same position. So yea, it would probably be nice some of the time for some people (to avoid having to manually copy-paste stuff or w.e. I guess). But indeed I think it’s fair to say they’re already doing unsupported or insecure things and so can put up with manually managing it themselves. I know some disagree, but that’s the reality of what ZFS upstream provides. That’s why I generally like the nudge towards using LTS only with ZFS—not doing so ends up in a special sort of hell.
