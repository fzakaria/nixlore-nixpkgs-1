From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: enable vulkan in small variant
Date: Thu, 18 Jan 2024 11:32:08 +0000
Message-ID: <281753.c1898306732@nixpkgs.nixlore.dev>
In-Reply-To: <281753@nixpkgs.nixlore.dev>
References: <281753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281753#issuecomment-1898306732
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Huh, I followed a hunch and removed vulkan-headers from buildInputs because libplacebo didn't add them and that made it work.~~

Nope. I actually had placebo still on accidentally...
