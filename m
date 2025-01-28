From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use ISO from Archive.org for ut1999 instead of buying GOG release
Date: Tue, 28 Jan 2025 12:45:42 +0000
Message-ID: <366387.c2618904377@nixpkgs.nixlore.dev>
In-Reply-To: <366387@nixpkgs.nixlore.dev>
References: <366387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366387#issuecomment-2618904377
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@XenGi I've added a followup pull request at #377549 - review welcome, especially because I am not super content with the way I've had to split up the build script to reuse what is possible from the Darwin build.

There was also a small change on the linux build, wehre I removed some duplication, so there is some possibility I screwed something up there. :)
