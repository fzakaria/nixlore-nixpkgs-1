From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcevcdec: 3.3.5 -> 3.3.7
Date: Tue, 13 May 2025 16:05:21 +0000
Message-ID: <403935.c2877132736@nixpkgs.nixlore.dev>
In-Reply-To: <403935@nixpkgs.nixlore.dev>
References: <403935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403935#issuecomment-2877132736
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, indeed it seems to remove the flag, but it seems to keep `VN_SDK_BUILD_DETAILS`, so it seems to still be reproducible? (a quick `nix-build --check` and inspecting /nix/store/v6rywiabdxp5ccmvq83kl0mbhh20qrc7-lcevcdec-3.3.7-lib/lib//liblcevc_dec_api.so for `build_date` looks good)

(updated the PR to update to 3.3.7)
