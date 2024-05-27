From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Mon, 27 May 2024 15:36:57 +0000
Message-ID: <302059.c2133711750@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2133711750
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a fedora kernel patch that skips simpledrm if nvidia-modeset=1 is set. I don't know if this could help fixing this issue:

https://src.fedoraproject.org/rpms/kernel/c/02afc25d13905b4f3444da24a66c61087792c68f?branch=f38
