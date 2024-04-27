From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndi: 5.6.0 -> 5.6.1 + update src and fix lib symlink
Date: Sat, 27 Apr 2024 15:48:01 +0000
Message-ID: <298259.r2026669179@nixpkgs.nixlore.dev>
In-Reply-To: <298259@nixpkgs.nixlore.dev>
References: <298259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298259#pullrequestreview-2026669179
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While nixpkgs review did not work, I successfully built with `nix build .#ndi`. It did successfully fetch and installed ndi libs.
![image](https://github.com/NixOS/nixpkgs/assets/50095635/e5f2eb83-86dc-43e7-a9a4-7446770d1733)

Successfully built `obs-studio-plugins.obs-ndi` as well.

![image](https://github.com/NixOS/nixpkgs/assets/50095635/fa359e43-b927-4f57-a474-c4b7d72a1bfd)

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
