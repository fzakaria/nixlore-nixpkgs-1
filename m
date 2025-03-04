From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-bin: don't wrap inside libexec
Date: Tue, 04 Mar 2025 16:39:25 +0000
Message-ID: <386808.c2698285933@nixpkgs.nixlore.dev>
In-Reply-To: <386808@nixpkgs.nixlore.dev>
References: <386808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386808#issuecomment-2698285933
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we actually encounter issues with it we could keep electron binary like it is in this PR, but wrap the other two in-place, like before.
