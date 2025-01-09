From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg-headless
Date: Thu, 09 Jan 2025 12:21:40 +0000
Message-ID: <372254.c2580024058@nixpkgs.nixlore.dev>
In-Reply-To: <372254@nixpkgs.nixlore.dev>
References: <372254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372254#issuecomment-2580024058
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From your description I gather that you might be having purity issues; something to do with the hardware or filesystem for instance. It could also be a rogue overlay which would also explain why you're building ffmpeg to begin with?

Please re-open when you are certain that your issue can actually be attributed to nixpkgs.
