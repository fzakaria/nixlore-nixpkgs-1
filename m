From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 17:09:08 +0000
Message-ID: <307833.c2086033936@nixpkgs.nixlore.dev>
In-Reply-To: <307833@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#issuecomment-2086033936
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
Blender relies on "metal" support, which the current apple sdk doesn't provide for x86_64-darwin.
Updating to `11_0` yields even different errors and `metal` support should officially start at `11_2`. My guess is, the sdk is just too old for the current blender.

I suggest revisting blender x86_64-darwin, after #229210 has been merged. 
aarch64-darwin works (but without metal render support)
