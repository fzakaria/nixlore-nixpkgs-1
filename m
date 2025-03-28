From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.129.0 -> 1.130.3
Date: Fri, 28 Mar 2025 22:28:21 +0000
Message-ID: <393108.c2762723723@nixpkgs.nixlore.dev>
In-Reply-To: <393108@nixpkgs.nixlore.dev>
References: <393108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393108#issuecomment-2762723723
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed two commits which allowed me to build for linux and freebsd (cherry picked onto my dev branch which has all the dependencies fixed for freebsd cross). I did not encounter any of the file-not-found errors. I did, however, encounter a hash mismatch. Feel free to remix or squash those commits in any way, I don't care about my commit authorship.
