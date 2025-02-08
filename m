From: "mtroberts" <mtroberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mokuro: AttributeError: module 'numpy' has no attribute 'bool8'. Did you mean: 'bool'?
Date: Sat, 08 Feb 2025 17:03:44 +0000
Message-ID: <380380.c2645846085@nixpkgs.nixlore.dev>
In-Reply-To: <380380@nixpkgs.nixlore.dev>
References: <380380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380380#issuecomment-2645846085
X-GitHub-Login: mtroberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it just needs a version bump to 0.2.2 where the Numpy incompatibility is fixed.

@TomaSajt
