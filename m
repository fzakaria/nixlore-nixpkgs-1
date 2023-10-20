From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: Use specific fs packages
Date: Fri, 20 Oct 2023 21:34:39 +0000
Message-ID: <262179.c1773422565@nixpkgs.nixlore.dev>
In-Reply-To: <262179@nixpkgs.nixlore.dev>
References: <262179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262179#issuecomment-1773422565
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur I don't think that `non-default-filesystems` is a good test since it doesn't test systemd stage 1 for anything :P But I've run all the `installer-systemd-stage-1` tests and all of those were fine.
