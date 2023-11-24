From: "hkalbasi" <hkalbasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.32.2 -> 0.32.3
Date: Fri, 24 Nov 2023 20:52:49 +0000
Message-ID: <269325.c1826077967@nixpkgs.nixlore.dev>
In-Reply-To: <269325@nixpkgs.nixlore.dev>
References: <269325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269325#issuecomment-1826077967
X-GitHub-Login: hkalbasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the instructions. Then I can use it via `pkgs.i3status-rust { withICUCalendar = true; }`? What will happen to the existing users of the package? Should they pass an empty `{}` to make it work, or does it work as is?
