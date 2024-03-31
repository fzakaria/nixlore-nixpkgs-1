From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva segmentation faults on wayland
Date: Sun, 31 Mar 2024 13:01:34 +0000
Message-ID: <299818.c2028716345@nixpkgs.nixlore.dev>
In-Reply-To: <299818@nixpkgs.nixlore.dev>
References: <299818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299818#issuecomment-2028716345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> vaapiVdpau
> ```

Whats the reason why you are still using that? It is pretty old and unmaintained.

---

Glad you find a solution. I don't have any multi GPU systems and things usually work smoother on just intel GPUs.
