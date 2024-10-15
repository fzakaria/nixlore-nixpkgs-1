From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Tue, 15 Oct 2024 17:58:20 +0000
Message-ID: <338181.r2370177976@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#pullrequestreview-2370177976
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm going to convert this to a draft until it includes the necessary change to make nix-daemon use `/var/tmp` by default. That seems to be the agreed upon direction here, especially since you've added it to the release notes. Feel free to undo at any time if this is unwarranted or if the change is added. I just want to make sure this isn't merged by mistake.
