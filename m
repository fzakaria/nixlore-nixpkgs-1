From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpv: 0.36.0 -> 0.37.0
Date: Tue, 30 Jan 2024 00:27:58 +0000
Message-ID: <270691.c1915824478@nixpkgs.nixlore.dev>
In-Reply-To: <270691@nixpkgs.nixlore.dev>
References: <270691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270691#issuecomment-1915824478
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libplacebo seems to fail on darwin. Not sure why mpv is searching for this even though vulkan support is only enabled on Linux. I don't have access to a darwin machine to debug this.
