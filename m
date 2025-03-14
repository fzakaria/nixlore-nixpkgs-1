From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ananicy: impossible to use ananicy-cpp with bpf enabled on hardened kernel
Date: Fri, 14 Mar 2025 19:13:33 +0000
Message-ID: <360957.c2725544900@nixpkgs.nixlore.dev>
In-Reply-To: <360957@nixpkgs.nixlore.dev>
References: <360957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360957#issuecomment-2725544900
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as `tracefs` support has been added in https://github.com/NixOS/nixpkgs/pull/388751. withBpf override patch for hardened kernel should be reverted now.
