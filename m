From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Sun, 26 Nov 2023 13:56:30 +0000
Message-ID: <269415.c1826791194@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1826791194
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I was able to successfully build ffmpeg 6.1 with libplacebo 6.338.1! All I did is make ffmpeg use nv-codec-headers-12 and [apply this update](https://github.com/NixOS/nixpkgs/pull/260538). I think we should wait until the nv-codec-headers-12 update gets merged, update ffmpeg and then update libplacebo.
