From: "rytswd" <rytswd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Sat, 23 Nov 2024 22:46:21 +0000
Message-ID: <357444.rc1855282840@nixpkgs.nixlore.dev>
In-Reply-To: <357444.rc1855174812@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev> <357444.rc1855174812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#discussion_r1855282840
X-GitHub-Login: rytswd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kcp/default.nix b/pkgs/applications/networking/cluster/kcp/default.nix

Thanks, I wasn't too clear about which one to use, so placed it near other Kubernetes related packages such as Helm and k3s. I can see many other packages under `pkgs/by-name/ku/`, which looks like a better place to store kcp setup 🙏
