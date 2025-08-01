From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: add kernelModule.patches option
Date: Fri, 01 Aug 2025 16:46:58 +0000
Message-ID: <419624.c3145172943@nixpkgs.nixlore.dev>
In-Reply-To: <419624@nixpkgs.nixlore.dev>
References: <419624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419624#issuecomment-3145172943
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 as per the original PR, the point is to allow specifically patching a kernel module, therefore avoiding a full kernel rebuild, which could take as much as an hour of rebuild time.
