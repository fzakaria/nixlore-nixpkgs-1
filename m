From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchaudio: fix build when cudaSupport is enabled
Date: Mon, 04 Dec 2023 15:03:20 +0000
Message-ID: <272052.c1838833984@nixpkgs.nixlore.dev>
In-Reply-To: <272052@nixpkgs.nixlore.dev>
References: <272052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272052#issuecomment-1838833984
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 272052` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.fairseq
- python310Packages.fairseq.dist
- python311Packages.fairseq
- python311Packages.fairseq.dist

  8 packages built:

- python310Packages.speechbrain
- python310Packages.speechbrain.dist
- python310Packages.torchaudio
- python310Packages.torchaudio.dist
- python311Packages.speechbrain
- python311Packages.speechbrain.dist
- python311Packages.torchaudio
- python311Packages.torchaudio.dist
