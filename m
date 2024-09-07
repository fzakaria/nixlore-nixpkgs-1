From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inputstream-adaptive: add symlink to libcdm_aarch64_loader, remove symlink for libssd_wv
Date: Sat, 07 Sep 2024 13:27:21 +0000
Message-ID: <339580.c2335187850@nixpkgs.nixlore.dev>
In-Reply-To: <339580@nixpkgs.nixlore.dev>
References: <339580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339580#issuecomment-2335187850
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to only create this symlink when the host platform is arm64? I guess, we need an optional input or the like.

Did you test if widevine works on non-arm64 with this change?
