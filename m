From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Mon, 27 Nov 2023 19:42:53 +0000
Message-ID: <270429.c1828492809@nixpkgs.nixlore.dev>
In-Reply-To: <270429@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#issuecomment-1828492809
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu I successfully built jellyfin-ffmpeg in my machine, a x86_64-linux one. The other builds are working as expected too. Ofborg's logs complain about the hash of the ffmpeg's override, but as you can see in the commit, it is there (that's why the other platforms and my local build build correctly).
