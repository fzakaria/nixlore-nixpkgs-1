From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_6: init at 12.6.0
Date: Sun, 16 Feb 2025 10:25:26 +0000
Message-ID: <377991.c2661365082@nixpkgs.nixlore.dev>
In-Reply-To: <377991@nixpkgs.nixlore.dev>
References: <377991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377991#issuecomment-2661365082
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to also package 12.5?

It's probably useful to package all versions. We ($WORK) are primarily interested in versions that are supported by Torch (so e.g. 11.8, 12.4, and 12.6 for Torch 2.6.0), so therefore this PR :).
