From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Tue, 06 May 2025 21:23:38 +0000
Message-ID: <403862.c2856031692@nixpkgs.nixlore.dev>
In-Reply-To: <403862@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#issuecomment-2856031692
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend making a new branch (branch off of master) then use `git cherry-pick` to pick your three commits onto the new branch, then to use `git push origin HEAD:sobjectizer-init --force-with-lease`.
Nixpkgs is a great way to learn new Git techniques, and I've made this mistake myself before 😄

The required commit hashes can be gleaned from the last three commit hashes in this PR.

If you want to review the state of your new branch, you can just push it to your repository, and only use the command above when you are satisfied.
