From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell acting strangely with mesa unstable on wayland
Date: Thu, 18 Apr 2024 23:40:46 +0000
Message-ID: <293581.c2065491872@nixpkgs.nixlore.dev>
In-Reply-To: <293581@nixpkgs.nixlore.dev>
References: <293581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293581#issuecomment-2065491872
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it was because the driver became llvmpipe. Not sure why that happened, but it's sorted now.
