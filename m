From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update to latest
Date: Sun, 08 Dec 2024 21:41:47 +0000
Message-ID: <353054.c2526395205@nixpkgs.nixlore.dev>
In-Reply-To: <353054@nixpkgs.nixlore.dev>
References: <353054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353054#issuecomment-2526395205
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel this should be merged. I'm currently in the process of going through nodePackages and removing as many as I can, so this contains a lot of useless updates that conflict with already pushed changes and more of my in-flight PRs. Also, we should really just have the package set frozen now, so that we can work on continuing to burn down the amount of packages in the set. Updating the set when it's already deprecated and we're encouraging people to move away from it is a bad idea, imo.
