From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] curl: 8.11.1 -> 8.12.0
Date: Mon, 10 Feb 2025 19:59:33 +0000
Message-ID: <380764.c2649104127@nixpkgs.nixlore.dev>
In-Reply-To: <380764@nixpkgs.nixlore.dev>
References: <380764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380764#issuecomment-2649104127
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, It's wrong described in the original PR.  We were applying patch for that CVE.  This PR removes that patch and uses a release that contains the same patch.  In other words, we had the CVE fix some time ago already, so it's confusing to say that this PR fixes it.
