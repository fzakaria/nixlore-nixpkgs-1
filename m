From: "Fireye04" <Fireye04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Fri, 19 Jun 2026 16:41:55 +0000
Message-ID: <355116.c4753349667@nixpkgs.nixlore.dev>
In-Reply-To: <355116@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#issuecomment-4753349667
X-GitHub-Login: Fireye04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I have a local update of this somewhere too. I can try and get this finished up. I think either in the dev version or the latest version, we might not need to override hwloc, though I don't think we can use extensions.

Built this derivation locally, works great, but as mentioned trying to use extensions throws the following error and coredumps: 

`An OpenGL Core Profile was requested, but it is not supported on the current platform. Falling back to a non-Core profile. Note that this might cause rendering issues.`
