From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: bind /etc/dconf
Date: Thu, 09 Jan 2025 16:37:51 +0000
Message-ID: <369279.c2580768222@nixpkgs.nixlore.dev>
In-Reply-To: <369279@nixpkgs.nixlore.dev>
References: <369279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369279#issuecomment-2580768222
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does cosmic need an FHS wrapper? Isn't it open-source?

I don't have any comment about the change itself, but COSMIC doesn't need or care about FHS wrappers. It's not relevant to COSMIC outside of them noticing dconf issues for FHS-wrapped apps while they happened to be running COSMIC
