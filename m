From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] electron: bump default version from 33 to 34
Date: Fri, 14 Mar 2025 19:47:35 +0000
Message-ID: <389203.c2725609800@nixpkgs.nixlore.dev>
In-Reply-To: <389203@nixpkgs.nixlore.dev>
References: <389203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389203#issuecomment-2725609800
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was only with having the original electron binary replaced with a wrapper.
For darwin, we don't do any wrapping inside the directory, so it's fine.
