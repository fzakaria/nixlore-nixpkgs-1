From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/create-amis.sh: add new AWS regions
Date: Tue, 05 Dec 2023 17:00:49 +0000
Message-ID: <263075.c1841234188@nixpkgs.nixlore.dev>
In-Reply-To: <263075@nixpkgs.nixlore.dev>
References: <263075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263075#issuecomment-1841234188
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't sound like all EC2 AMI images will be dropped, possibly just ZFS AMI images, see https://github.com/NixOS/nixpkgs/pull/269240#issuecomment-1823412944 by @arianvp.
In that case, this PR for new regions is still relevant.
