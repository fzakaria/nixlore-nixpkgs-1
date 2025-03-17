From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix systemd-ssh changes
Date: Mon, 17 Mar 2025 03:53:29 +0000
Message-ID: <390565.c2728059256@nixpkgs.nixlore.dev>
In-Reply-To: <390565@nixpkgs.nixlore.dev>
References: <390565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390565#issuecomment-2728059256
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't there a way to mark something as not to be run in Hydra?

@philiptaron Even if we did that, we still shouldn't be using an ISO for it. That's a really heavyweight way to start a VM. I don't think we can afford to resolve this right now. If someone wants to write a better test in the future, they may.

FWIW, we're not just testing less here. We're also testing more, because we weren't testing the container path before.
