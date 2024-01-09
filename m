From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: apply runpath setup hooks to non-executable ELF files
Date: Tue, 09 Jan 2024 13:36:56 +0000
Message-ID: <277213.r1811166564@nixpkgs.nixlore.dev>
In-Reply-To: <277213@nixpkgs.nixlore.dev>
References: <277213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277213#pullrequestreview-1811166564
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Beside @SomeoneSerge 's remarks (although I feel some of them are a bit outside of the scope of such a PR), I agree that there's no obvious reason to process only files with the executable bit set.

Reviewed-by: yannham <yannham@users.noreply.github.com>
