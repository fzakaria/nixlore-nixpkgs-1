From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate python packages from nose to pynose
Date: Tue, 09 Jul 2024 00:48:42 +0000
Message-ID: <311054.c2215850981@nixpkgs.nixlore.dev>
In-Reply-To: <311054@nixpkgs.nixlore.dev>
References: <311054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311054#issuecomment-2215850981
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, w.r.t. the edit: one could `ACCEPT_LICENSE="NVIDIA-CUDA"`, or since that is part of the `@EULA` group, `ACCEPT_LICENSE="@EULA"` if one doesn't mind an EULA in general.
