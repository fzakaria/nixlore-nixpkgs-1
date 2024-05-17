From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plymouth-matrix-theme: init at 0.1.0-unstable-19-02-2017
Date: Fri, 17 May 2024 16:24:57 +0000
Message-ID: <312459.c2117952010@nixpkgs.nixlore.dev>
In-Reply-To: <312459@nixpkgs.nixlore.dev>
References: <312459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312459#issuecomment-2117952010
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can, if you checkout this branch (use GH CLI: `gh pr checkout 312459`) and use `git rebase --interactive HEAD~5`
HEAD~5 being how back you wanna go. Change the commit keyword from `pick` to `squash` in the editor. Then force push the changes.
Lemme do a demonstration.
