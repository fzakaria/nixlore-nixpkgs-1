From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lv_img_conv
Date: Sun, 09 Jun 2024 02:19:07 +0000
Message-ID: <318122.c2156275360@nixpkgs.nixlore.dev>
In-Reply-To: <318122@nixpkgs.nixlore.dev>
References: <318122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318122#issuecomment-2156275360
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fascinating, you're right. I was using it to build infinitime too and have that working now by adding `pillow` to my devShell's python environemnt.

might just want to mark it as broken and move along then. cheers
