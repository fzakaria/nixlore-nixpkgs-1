From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchaudio: fix build when cudaSupport is enabled
Date: Mon, 04 Dec 2023 14:54:30 +0000
Message-ID: <272052.r1762639368@nixpkgs.nixlore.dev>
In-Reply-To: <272052@nixpkgs.nixlore.dev>
References: <272052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272052#pullrequestreview-1762639368
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I haven't tested the PR in isolation from the setupCudaHook https://github.com/NixOS/nixpkgs/pull/271078#issuecomment-1837198031 changes, but I think it should be still sufficient (the only difference is how we pass the cuda libraries to torchaudio, via the hook or, as is currently on master, manually)

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
