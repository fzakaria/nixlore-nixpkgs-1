From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: switch from sciter to flutter UI
Date: Fri, 19 Jan 2024 12:18:23 +0000
Message-ID: <281906.c1900315746@nixpkgs.nixlore.dev>
In-Reply-To: <281906@nixpkgs.nixlore.dev>
References: <281906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281906#issuecomment-1900315746
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently compilation is failing at the webm-sys part of the crate (I've also enabled all the features I saw for rustdesk in their Cargo.toml while I'm at it). Unsure why this is happening as libvpx is in the inputs, as with cmake/glibc (including gcc doesnt make a difference)
![image](https://github.com/NixOS/nixpkgs/assets/50517631/1864547e-7698-41ad-a9e1-e7f31b9463d3)
