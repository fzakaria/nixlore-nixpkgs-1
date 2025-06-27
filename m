From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/jellyfin: unable to transcode videos with Nvidia
Date: Fri, 27 Jun 2025 13:54:38 +0000
Message-ID: <417038.c3013170702@nixpkgs.nixlore.dev>
In-Reply-To: <417038@nixpkgs.nixlore.dev>
References: <417038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417038#issuecomment-3013170702
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya! Sorry for the late reply.

So if we look at the [compat matrix](https://developer.nvidia.com/video-encode-and-decode-gpu-support-matrix-new), we can see only h264 is supported really.

What settings have you enabled in your transcoding? Make sure to only check what your GPU can support in this case.

---

I sometimes also get this error, but only once or twice. After that it works as well, so the previous point might not be related.
