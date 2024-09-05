From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwarden-{cli,desktop}: 2024.8.1 -> 2024.8.2, add updateScripts
Date: Thu, 05 Sep 2024 19:16:56 +0000
Message-ID: <339877.r2283899755@nixpkgs.nixlore.dev>
In-Reply-To: <339877@nixpkgs.nixlore.dev>
References: <339877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339877#pullrequestreview-2283899755
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do these need to be updated in tandem or can they be updated independently from each other?
I ask because if it's the former, then we should use `_experimental-update-script-combinators.sequence`
