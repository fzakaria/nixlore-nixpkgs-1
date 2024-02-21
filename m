From: "IceDBorn" <IceDBorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: add deps for wayland support
Date: Wed, 21 Feb 2024 13:50:45 +0000
Message-ID: <290320.c1956697333@nixpkgs.nixlore.dev>
In-Reply-To: <290320@nixpkgs.nixlore.dev>
References: <290320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290320#issuecomment-1956697333
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought this was already supported, but apparently not 🤷

I thought the same thing, too. I figured it out the hard way. My GPU crashes when Xwayland windows use a lot of its resources, and the only fix I have found is to run games without Xwayland. ([Proton-TKG 9+](https://github.com/Frogging-Family/wine-tkg-git?tab=readme-ov-file#proton-nightly-builds) with these [tweaks](https://github.com/Frogging-Family/wine-tkg-git/issues/1104) is an example).
