From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Sun, 12 Nov 2023 10:50:27 +0000
Message-ID: <262790.c1807089514@nixpkgs.nixlore.dev>
In-Reply-To: <262790@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#issuecomment-1807089514
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @utkarshgupta137 !  Sorry to hear you were affected by the breakage... and sorry for coming to the party late, I missed the notification on an already merged/closed PR.  :sweat:

Long story short, I fucked up rewriting all the sudo work after people chose to split `sudo` and `sudo-rs` modules, which introduced subtle differences between the two... like one being enabled by default  >_>'

@yu-re-ka Many thanks for catching this and making a fixup PR  <3
