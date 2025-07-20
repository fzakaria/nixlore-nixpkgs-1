From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atalkd: init
Date: Sun, 20 Jul 2025 22:25:38 +0000
Message-ID: <425554.c3094830755@nixpkgs.nixlore.dev>
In-Reply-To: <425554@nixpkgs.nixlore.dev>
References: <425554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425554#issuecomment-3094830755
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to that, the systemd logic to wait on the interfaces to be present via udev, isn't impacted by an empty interfaces set.
