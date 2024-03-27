From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: Make kbrequest.target configurable
Date: Wed, 27 Mar 2024 01:10:04 +0000
Message-ID: <299310.c2021742901@nixpkgs.nixlore.dev>
In-Reply-To: <299310@nixpkgs.nixlore.dev>
References: <299310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299310#issuecomment-2021742901
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/systemd How do we feel about changing the default? I suppose if we are going to change the default behavior, this PR would be a sensible place to do it. And it seems to be the upstream recommendation. I reacted negatively to changing the default simply because changing default behavior is usually something that needs to be done with care. I'm not against it. Though, it certainly does need to be in the release notes.
