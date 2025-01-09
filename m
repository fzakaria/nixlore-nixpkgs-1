From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd dependency cycles should be able to cause a build failure
Date: Thu, 09 Jan 2025 09:27:46 +0000
Message-ID: <360426.c2579570137@nixpkgs.nixlore.dev>
In-Reply-To: <360426@nixpkgs.nixlore.dev>
References: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426#issuecomment-2579570137
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really interesting. I'd love to get better systemd unit verification at build time, but so far it has seemed limited by `systemd-analyze` being not so good. I think we need to make some improvements in upstream systemd for this.
