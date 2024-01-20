From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: remove nsight-systems from cuda 10
Date: Sat, 20 Jan 2024 00:04:13 +0000
Message-ID: <282170.r1833991558@nixpkgs.nixlore.dev>
In-Reply-To: <282170@nixpkgs.nixlore.dev>
References: <282170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282170#pullrequestreview-1833991558
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cuda 10 might just be relevant to people with quite old hardware. But did run into an issue where cudatoolkit was picking up these vendored libraries for some older jetpack builds.

Since we construct our own cudaPackages.backendStdenv, I don't think we have use for the nvidia vendored tools. Instead removing them here seems like the right path forward.
