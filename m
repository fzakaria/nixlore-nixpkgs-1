From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{bcache,lvm}: enable when using systemd in stage 1 initrd
Date: Fri, 11 Oct 2024 00:38:28 +0000
Message-ID: <343760.c2406308721@nixpkgs.nixlore.dev>
In-Reply-To: <343760@nixpkgs.nixlore.dev>
References: <343760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343760#issuecomment-2406308721
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is enabled by default AFAIK

@JohnRTitor No it isn't? It's only enabled by default with a sufficiently old `stateVersion`.
