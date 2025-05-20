From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmtools.diskImageFuns: drop EOL distributions
Date: Tue, 20 May 2025 16:41:48 +0000
Message-ID: <409108.c2895164838@nixpkgs.nixlore.dev>
In-Reply-To: <409108@nixpkgs.nixlore.dev>
References: <409108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409108#issuecomment-2895164838
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect you can yank further and remove now-unused helpers, etc.

Eh, maybe they’ll be useful in future. I mostly wanted to get rid of the last users of some of these mirrors.

I am not sure that the CentOS stuff will be useful to anyone in future though since that distribution is dead. The Ubuntu and Debian ones follow the same pattern as the versions that remain. So I’m not sure what pointer you want to see left here.
