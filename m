From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.darwin: bootstrap darwin using updated tools
Date: Sat, 06 Apr 2024 22:23:34 +0000
Message-ID: <301252.c2041220429@nixpkgs.nixlore.dev>
In-Reply-To: <301252@nixpkgs.nixlore.dev>
References: <301252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301252#issuecomment-2041220429
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhhh, what? The contributor who got us to include the vulnerable `xz` in the Darwin bootstrap just deleted their account?

I have not uploaded the bootstrap tarballs here. I think perhaps we should revoke the vulnerable ones entirely? Even though AFAIK the xz malware does not do anything when running on Darwin.

cc. @mweinelt @reckenrode @grahamc
