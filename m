From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gpupad_2.5.5_=E2=86=92_2.6.1?=
Date: Sun, 04 May 2025 04:55:22 +0000
Message-ID: <403792.c2849006781@nixpkgs.nixlore.dev>
In-Reply-To: <403792@nixpkgs.nixlore.dev>
References: <403792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403792#issuecomment-2849006781
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on it, as you recommended, but discovered a [breaking issue](https://github.com/houmain/gpupad/issues/22) on 2.6.0. It crashes right away when you open any of the raytracing samples.

It may be better to wait until the issue is fixed before updating the Nixpkgs version. I'll submit another update request (and a PR) when it's fixed.
