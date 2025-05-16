From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall{,-gui}: modernize and update
Date: Fri, 16 May 2025 19:23:54 +0000
Message-ID: <406611.c2887512168@nixpkgs.nixlore.dev>
In-Reply-To: <406611@nixpkgs.nixlore.dev>
References: <406611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406611#issuecomment-2887512168
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 2.2.1.

- Frontend is now using qt6
- Marked frontend as broken on everything except Linux because idc
- Dropped the line that makes udev rules use uaccess since it's now upstream
- Added `$out/bin` to frontend's PATH so it can find the cli
