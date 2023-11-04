From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ranger: Can't `. ranger` to keep current directory
Date: Sat, 04 Nov 2023 14:32:31 +0000
Message-ID: <265438.c1793460698@nixpkgs.nixlore.dev>
In-Reply-To: <265438@nixpkgs.nixlore.dev>
References: <265438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265438#issuecomment-1793460698
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easiest way forward here is probably to patch what the wrapper script would do directly into the `ranger` script.
