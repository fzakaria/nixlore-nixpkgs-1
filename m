From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update failure: update-nongnu-devel
Date: Thu, 03 Oct 2024 04:23:59 +0000
Message-ID: <346034.c2390488130@nixpkgs.nixlore.dev>
In-Reply-To: <346034@nixpkgs.nixlore.dev>
References: <346034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346034#issuecomment-2390488130
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be solved by adding missing version transformation, e.g., `.-2.` -> `beta`, for tarball links.
