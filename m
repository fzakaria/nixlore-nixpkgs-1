From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: init at 0.7.1
Date: Tue, 21 May 2024 18:17:02 +0000
Message-ID: <311593.c2123182895@nixpkgs.nixlore.dev>
In-Reply-To: <311593@nixpkgs.nixlore.dev>
References: <311593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311593#issuecomment-2123182895
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa is there a nice way i can check if the desktop file is working (e.g. having it picked up by gnome and clicking it), i currentlly have it added as `((import /home/hannes/Repos/nixpkgs {}).rquickshare)` to my homemanager config and then impurely update my whole system, which seems like a bad way to add the share output of my derivation to the xdg_path
