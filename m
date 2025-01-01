From: "pluslatte" <pluslatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to launch mozc_tool
Date: Wed, 01 Jan 2025 14:25:53 +0000
Message-ID: <367836.c2567029733@nixpkgs.nixlore.dev>
In-Reply-To: <367836@nixpkgs.nixlore.dev>
References: <367836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367836#issuecomment-2567029733
X-GitHub-Login: pluslatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my end, I was able to solve this problem by adding `xcb` to the environment variable `QT_QPA_PLATFORM` from Hyprland config.
