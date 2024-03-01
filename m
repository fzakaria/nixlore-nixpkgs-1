From: "Dines97" <Dines97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Dlib_won=E2=80=99t_use_CUDA_without_setting_nixpkgs.config.?= =?utf-8?q?cudaSupport_to_true.?=
Date: Fri, 01 Mar 2024 11:09:56 +0000
Message-ID: <292532.c1972992666@nixpkgs.nixlore.dev>
In-Reply-To: <292532@nixpkgs.nixlore.dev>
References: <292532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292532#issuecomment-1972992666
X-GitHub-Login: Dines97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I believe #243880 this issue can be related to this issue. For people affected by this they can enable nixpkgs.config.cudaSupport = true; globally (which causes a bit of mass rebuilds on system). Also, I’m wondering why options defined in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/config.nix are not searchable in https://search.nixos.org/ which could save me a bit of time.
