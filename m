From: "charlesfsl" <charlesfsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs should do something to stop line endings being converted to CRLF
Date: Wed, 09 Jul 2025 15:23:29 +0000
Message-ID: <423762.c3053066609@nixpkgs.nixlore.dev>
In-Reply-To: <423762@nixpkgs.nixlore.dev>
References: <423762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423762#issuecomment-3053066609
X-GitHub-Login: charlesfsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the fix for a new CVE in Git related to how it handles line endings would address this issue?

 - https://dgl.cx/2025/07/git-clone-submodule-cve-2025-48384
 - https://www.cvedetails.com/cve/CVE-2025-48384/

It's fixed in git v2.49.1 and v2.50.1.

I came here checking to see if work was underway to update Git in Nixpkgs.
