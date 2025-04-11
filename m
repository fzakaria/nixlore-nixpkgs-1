From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-cosmic: substitute fallback background path
Date: Fri, 11 Apr 2025 22:08:53 +0000
Message-ID: <397972.r2761675063@nixpkgs.nixlore.dev>
In-Reply-To: <397972@nixpkgs.nixlore.dev>
References: <397972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397972#pullrequestreview-2761675063
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/pop-os/xdg-desktop-portal-cosmic/blob/b655a8ef068390e20740d48f267e9e23b173c198/src/widget/screenshot.rs#L196-L198

also contains a reference to /usr that should likewise be patched
