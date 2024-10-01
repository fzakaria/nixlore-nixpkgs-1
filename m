From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bcachefs unlock generator
Date: Tue, 01 Oct 2024 03:32:43 +0000
Message-ID: <345207.c2384711359@nixpkgs.nixlore.dev>
In-Reply-To: <345207@nixpkgs.nixlore.dev>
References: <345207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345207#issuecomment-2384711359
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjm Yea, I'm debugging some issues with the generator on my test system, but my intention is to add the `--credential` option to the `systemd-ask-password` call so that it can work pretty seamlessly with the TPM.
