From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: no maintainer reviews in draft mode
Date: Sat, 11 Jan 2025 23:20:52 +0000
Message-ID: <372479.c2585476573@nixpkgs.nixlore.dev>
In-Reply-To: <372479@nixpkgs.nixlore.dev>
References: <372479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372479#issuecomment-2585476573
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One scenario where no-ping-draft-mode was used is «make pull request against master, run CI, oh no too many rebuilds, draft, retarget to staging, undraft».
