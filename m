From: "mynery" <mynery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-ffmpeg-codecs on aarch64
Date: Fri, 11 Apr 2025 05:02:27 +0000
Message-ID: <304751.c2795841536@nixpkgs.nixlore.dev>
In-Reply-To: <304751@nixpkgs.nixlore.dev>
References: <304751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2795841536
X-GitHub-Login: mynery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, cursor just depends on the plain "ffmpeg" package, so ideally this would just be the aarch64 version of that package and can be handled completely transparent in regards to software relying on ffmpeg.
