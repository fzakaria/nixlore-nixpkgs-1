From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-gcc-version: 12 -> 13 if stdenv.isDarwin
Date: Sat, 27 Jan 2024 16:12:37 +0000
Message-ID: <284165.c1913226886@nixpkgs.nixlore.dev>
In-Reply-To: <284165@nixpkgs.nixlore.dev>
References: <284165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284165#issuecomment-1913226886
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to say this shouldn’t affect the DXVK issue because it’s cross-compiling to Windows, but apparently the cross compiler version is based on your platform’s default GCC. That’s … unexpected (and somewhat unhelpful).

The MoltenVK issue is going to be addressed this weekend. In the meantime, Wine can be tested by building it without Vulkan support. If it’s already building on Linux, I don’t expect problems with Wine on Darwin beyond the usual.
