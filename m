From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Wed, 25 Sep 2024 02:52:26 +0000
Message-ID: <338264.c2372785857@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2372785857
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS I found that hash is not stable because `vendor_dir/bazel-external/` contains links to build directory which is not stable too, for example:
* 1st run: `/private/tmp/nix-build-bazelDeps.drv-1/`
* 2d run: `/private/tmp/nix-build-bazelDeps.drv-2/`

https://github.com/user-attachments/assets/556bab3b-5707-46b4-85b5-9ea5e45bc14f
