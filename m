From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zed-editor: 0.176.2 -> 0.176.3
Date: Fri, 07 Mar 2025 06:28:20 +0000
Message-ID: <387808.r2666370320@nixpkgs.nixlore.dev>
In-Reply-To: <387808@nixpkgs.nixlore.dev>
References: <387808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387808#pullrequestreview-2666370320
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the second commit, I wanted to avoid recursively importing `zed-editor` altogether, but then we need to move the fhs letbinding to inside rustPackage.
