From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snapshot cannot play camera stream
Date: Wed, 30 Oct 2024 09:29:33 +0000
Message-ID: <261217.c2446319520@nixpkgs.nixlore.dev>
In-Reply-To: <261217@nixpkgs.nixlore.dev>
References: <261217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261217#issuecomment-2446319520
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the issue was that the loopback camera was the default device (/dev/video0) after changing that (see programs.obs.enableVirtualCamera) snapshot works now fine. Don't know if you guys have another issue but as this came up in my search, I thought I'd share this.
