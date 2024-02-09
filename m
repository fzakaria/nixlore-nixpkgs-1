From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcm2niix: 1.0.20211006 -> 1.0.20230411
Date: Fri, 09 Feb 2024 18:33:24 +0000
Message-ID: <286906.c1936417838@nixpkgs.nixlore.dev>
In-Reply-To: <286906@nixpkgs.nixlore.dev>
References: <286906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286906#issuecomment-1936417838
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for any confusion. Not relevant for this PR. No action required.

More context:

dcm_qa is a repo containing a test suite for dcm2niix. I ran the test suite as part of reviewing this PR. The test suite contains a set of reference files, then does conversions and compares to the reference files. However, the Nix dcm2niix output two files that weren't in the original reference set. The creator of dcm2niix commented in dcm_qa#9 and it sounds like it's because we're compiling Nix dcm2niix with JPEG2000 support.
