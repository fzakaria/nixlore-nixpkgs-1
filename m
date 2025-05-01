From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Thu, 01 May 2025 00:32:25 +0000
Message-ID: <327982.c2843798661@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2843798661
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe from the original discussion there were two principal issues:
1. Browsers take a ton of resources to build and would be a huge job on hydra so nixpkgs is especially hesitant about adding new browsers
2. Browsers are one of the most security-critical applications on a user's system because it's constantly making requests to untrusted network resources, executing arbitrary code, and sits between the user and almost everything they do on the internet. Maybe only second to the kernel and actual cryptography/encryption software. So any sign of mishandling of security (like when Zen rolled back to a version with known CVEs) is extra fatal in the eyes of nixpkgs security team.

Personally I believe Zen is established enough at this point that we should consider looking past (1), but Zen still seems like it's still just a one-man operation and I'm not sure how confident we can be in their handling of security and vulnerabilities in the future.
