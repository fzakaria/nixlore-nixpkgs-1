From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sat, 25 May 2024 10:51:53 +0000
Message-ID: <314450.c2131210128@nixpkgs.nixlore.dev>
In-Reply-To: <314450@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#issuecomment-2131210128
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I own a `aarch64-darwin` device so I would help out with testing for Apple Silicon.

I would like to note that for `aarch64-darwin` builds, you should disable OpenBLAS as it's somewhat useless since it's very slow, and all `aarch64-darwin` devices come with Metal Support.

For ROCm, we should use <https://github.com/YellowRoseCx/koboldcpp-rocm> (as mentioned in <https://github.com/LostRuins/koboldcpp/tree/v1.66?tab=readme-ov-file#amd>).
