From: "tani" <tani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Fri, 04 Oct 2024 12:10:42 +0000
Message-ID: <346392.c2393562526@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2393562526
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the perspective of testing, if I may say so, a file that is certified is marked as correct in ACL2. Therefore, when building with the 'basic' option, the libraries built with 'basic' are guaranteed to be correct, and files that were not built with 'basic' cannot be loaded. In other words, regarding your concern about professional use, rest assured that the 'basic' option will still guarantee correct operation.

Have you used ACL2 before, and are your comments based on that experience?
