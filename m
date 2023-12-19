From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_2.cudatoolkit: 12.2.0 -> 12.2.2
Date: Tue, 19 Dec 2023 15:41:58 +0000
Message-ID: <275313.c1863006124@nixpkgs.nixlore.dev>
In-Reply-To: <275313@nixpkgs.nixlore.dev>
References: <275313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275313#issuecomment-1863006124
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! Thanks! Just one remark about the commit message: this PR makes `cudaPackages_12_2.cudatoolkit` catch up with the rest of `cudaPackages_12_2`, which are already at 12.2.2:
> 
> ```
> ❯ nix eval nixpkgs#cudaPackages_12_2.cudaVersion
> "12.2"
> ❯ nix eval nixpkgs#cudaPackages_12_2.libnvjpeg.version
> "12.2.2.4"
> ❯ nix eval nixpkgs#cudaPackages_12_2.cudatoolkit.version
> "12.2.0"
> ```
> 
> I think it's a bit confusing, but we keep `cudaPackages.cudatoolkit` for compatibility. @timothyklim could you update the commit message to reflect the full attribute path?

done
