From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use sudo inside distrobox
Date: Sun, 14 Jul 2024 01:57:25 +0000
Message-ID: <325067.c2227165221@nixpkgs.nixlore.dev>
In-Reply-To: <325067@nixpkgs.nixlore.dev>
References: <325067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325067#issuecomment-2227165221
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if it was present, it wouldn't work because our sudo refuses to work within user namespaces as doing so would be a privilege escalation vuln.

How does this work on other distros?
