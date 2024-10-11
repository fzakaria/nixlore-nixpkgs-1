From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LogSeq: Pin electron 27 until upstream is updated
Date: Fri, 11 Oct 2024 12:55:24 +0000
Message-ID: <347293.c2407357597@nixpkgs.nixlore.dev>
In-Reply-To: <347293@nixpkgs.nixlore.dev>
References: <347293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347293#issuecomment-2407357597
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change you propose gives the identical result, perhaps requiring less changes to the code. But the package has already been moved to the "by-name" list, so that would revert it.

I would also point out that somebody was already working on [building Logseq from source](https://github.com/NixOS/nixpkgs/pull/340128). The PR is still in draft. I'm giving it a shot as well this weekend.
