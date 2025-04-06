From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [backport release-24.11] pgadmin: 8.12 -> 9.2
Date: Sun, 06 Apr 2025 17:16:28 +0000
Message-ID: <396379.c2781518625@nixpkgs.nixlore.dev>
In-Reply-To: <396379@nixpkgs.nixlore.dev>
References: <396379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396379#issuecomment-2781518625
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think that still makes sense. The point is, that there is no reference to the changes you made, they are not all coming from the PR you linked. So I can't easily verify that this is what we did on master, instead I would need to review the PR entirely from scratch.

IIUC, you can pick those commits with `-x` and then remove the stuff you don't need. I.e. you can do partial picks, as long as you do them separately and with `-x`. That should still make the "check cherry picks" job happy and much easier to review.
