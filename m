From: "natjw" <natjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-control-center: takges ages to start up
Date: Fri, 31 Jan 2025 08:34:11 +0000
Message-ID: <376316.c2626645793@nixpkgs.nixlore.dev>
In-Reply-To: <376316@nixpkgs.nixlore.dev>
References: <376316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376316#issuecomment-2626645793
X-GitHub-Login: natjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have debugged this a bit and it seems to be caused by vulkan. With the `GSK_RENDERER` environment variable set to `vulkan`, gnome apps like calculator or settings take 15 seconds to start. With it set to `gl` or `ngl` the apps start instantly again.
