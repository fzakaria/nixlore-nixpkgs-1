From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:22:57 +0000
Message-ID: <372979.r2685983325@nixpkgs.nixlore.dev>
In-Reply-To: <372979@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#pullrequestreview-2685983325
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a few questions about the systemd service files I'd like to understand before ✅, but I'm inclined to merge after that.

The one piece that looks most scary to me is the new `tmpfiles.d` configuration, which is doing more than just SSH stuff.
