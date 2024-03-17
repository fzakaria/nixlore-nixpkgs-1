From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME 45 updates (2024-03-17)
Date: Sun, 17 Mar 2024 13:31:46 +0000
Message-ID: <296652.c2002472727@nixpkgs.nixlore.dev>
In-Reply-To: <296652@nixpkgs.nixlore.dev>
References: <296652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296652#issuecomment-2002472727
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the only notable change here is silent disabling of the rt-scheduler experimental feature in mutter, but with the reasoning upstream provides I understand wanting to ship this ahead of 46.
