From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clang unable to find headers of compiler-rt
Date: Mon, 11 Mar 2024 17:43:30 +0000
Message-ID: <294281.c1989058403@nixpkgs.nixlore.dev>
In-Reply-To: <294281@nixpkgs.nixlore.dev>
References: <294281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294281#issuecomment-1989058403
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be a case of using a wrapped clang vs using an unwrapped clang. But not completely sure what the right way is then to get a wrapped version.
