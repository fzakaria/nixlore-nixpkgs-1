From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warp-terminal: Doesn't work on Wayland (defaults back to XWayland)
Date: Thu, 27 Mar 2025 18:03:52 +0000
Message-ID: <393675.c2758989443@nixpkgs.nixlore.dev>
In-Reply-To: <393675@nixpkgs.nixlore.dev>
References: <393675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393675#issuecomment-2758989443
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to use `override` not `overrideAttrs`.
