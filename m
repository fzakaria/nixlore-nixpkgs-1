From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Wed, 24 Jul 2024 17:19:44 +0000
Message-ID: <327382.c2248532529@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2248532529
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like debugfs is not required, only tracefs, which can be enabled with
> 
> ```nix
> fileSystems."/sys/kernel/tracing" = {
>   device = "tracefs";
>   fsType = "tracefs";
> };
> ```

Good to know. Maybe i'll disable once again debugfs.
