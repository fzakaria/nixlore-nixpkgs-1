From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wezterm rendering is broken in master
Date: Fri, 23 Aug 2024 10:13:29 +0000
Message-ID: <336069.c2306768055@nixpkgs.nixlore.dev>
In-Reply-To: <336069@nixpkgs.nixlore.dev>
References: <336069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336069#issuecomment-2306768055
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on aarch64-darwin, where no wayland is used.

However, enabling `front_end = "WebGpu"` fixes the issue.
