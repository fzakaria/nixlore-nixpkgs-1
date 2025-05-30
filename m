From: "nodupe" <nodupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Filebot 5.1.5 package fails to load mediainfo library
Date: Fri, 30 May 2025 18:31:04 +0000
Message-ID: <368637.c2923121755@nixpkgs.nixlore.dev>
In-Reply-To: <368637@nixpkgs.nixlore.dev>
References: <368637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368637#issuecomment-2923121755
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've proposed a patch that replaces the bundled libmediainfo with one provided by nixos. It should solve the issue.
