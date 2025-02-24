From: "iamrecursion" <iamrecursion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg_7: Segfault when encoding with libx265 codec
Date: Mon, 24 Feb 2025 23:35:19 +0000
Message-ID: <383210.c2679939612@nixpkgs.nixlore.dev>
In-Reply-To: <383210@nixpkgs.nixlore.dev>
References: <383210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383210#issuecomment-2679939612
X-GitHub-Login: iamrecursion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this one as well, but I just want to say it's not nixpkgs specific. It happens on ffmpeg from other packages sources as well, as long as they are using a new-enough libx265.
