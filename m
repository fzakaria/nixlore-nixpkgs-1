From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Sat, 07 Sep 2024 09:41:00 +0000
Message-ID: <283317.c2335134040@nixpkgs.nixlore.dev>
In-Reply-To: <283317@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#issuecomment-2335134040
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhendric When testing the package, the binaries are not installed. Not sure how it worked before (we used it in production) but this has been fixed. If you have any comment about the wrapping, please tell me.
Edit: tested with vep -i homo_sapiens_GRCh38.vcf --cache . --merged
