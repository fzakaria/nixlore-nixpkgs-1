From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_k3s:_k3s=5F1=5F27_=E2=86=92_k3s=5F1=5F28?=
Date: Fri, 09 Feb 2024 03:57:06 +0000
Message-ID: <287344.c1935297582@nixpkgs.nixlore.dev>
In-Reply-To: <287344@nixpkgs.nixlore.dev>
References: <287344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287344#issuecomment-1935297582
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we just missed the window to make `k3s = k3s_1_28` for NixOS 23.11, I don't think there is any reason we could not go with `k3s = k3s_1_29` for current unstable, but I know that has implications for anyone running a cluster currently as they will suddenly jump two major versions with potential breaking changes.
