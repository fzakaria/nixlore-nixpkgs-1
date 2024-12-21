From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: 0.34.0 -> 0.36.1
Date: Sat, 21 Dec 2024 15:19:18 +0000
Message-ID: <364292.c2558149752@nixpkgs.nixlore.dev>
In-Reply-To: <364292@nixpkgs.nixlore.dev>
References: <364292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364292#issuecomment-2558149752
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/inspektor-gadget/inspektor-gadget/commit/59763743436b15272fa63a189a2a7b1a804f4bec broke the ability to output version without a valid `kubeconfig`, causing the test to fail.
