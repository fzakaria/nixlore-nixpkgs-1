From: "tani" <tani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Fri, 04 Oct 2024 11:37:11 +0000
Message-ID: <346392.c2393503423@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2393503423
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error mentioned above has been fixed in [this pull request](https://github.com/acl2/acl2/pull/1496), and we are currently waiting for the release. The build error should be resolved soon. With that in mind, I would like to discuss whether the build option `all` (which signs all libraries, including unnecessary ones) is truly necessary.
