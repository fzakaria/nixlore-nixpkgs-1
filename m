From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No video output on VLC for AV1 encoded videos
Date: Wed, 27 Mar 2024 14:07:53 +0000
Message-ID: <299174.c2022864862@nixpkgs.nixlore.dev>
In-Reply-To: <299174@nixpkgs.nixlore.dev>
References: <299174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299174#issuecomment-2022864862
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know what is weirder? `libvdpau_trace.so` is not found here too!
It complains with the absence of this sofile and ... executes the video plus sound!
