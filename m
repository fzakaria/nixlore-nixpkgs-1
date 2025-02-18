From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: ffmpeg_4 -> ffmpeg_6
Date: Tue, 18 Feb 2025 23:05:54 +0000
Message-ID: <383161.r2625241989@nixpkgs.nixlore.dev>
In-Reply-To: <383161@nixpkgs.nixlore.dev>
References: <383161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383161#pullrequestreview-2625241989
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks great, thanks! Maybe @lf- could confirm if this still fixes the original issue?

If there are upstream changes for newer FFmpegs, the WIP 4.x is a mess, and it’s not clear if they’re going to cut another 3.x release, perhaps we should simply pin the Git HEAD of the 3.x branch. It seems we could drop both patches if we do that.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
