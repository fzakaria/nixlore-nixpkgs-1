From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: use bashInteractive instead of which
Date: Fri, 16 May 2025 00:06:32 +0000
Message-ID: <407372.c2885311886@nixpkgs.nixlore.dev>
In-Reply-To: <407372@nixpkgs.nixlore.dev>
References: <407372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407372#issuecomment-2885311886
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa @lucasew  could you please re-review & re-test?
I used `lib.getExe` and removed extra quotation marks.

I manually tested the phase, and it worked. An example file I checked https://github.com/cockpit-project/cockpit/blob/fe50a45e4318a768c80038d86914af804011d5a9/src/pam-ssh-add/pam-ssh-add.c#L514
