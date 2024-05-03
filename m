From: "Sleepful" <Sleepful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Fri, 03 May 2024 16:34:03 +0000
Message-ID: <296049.c2093365461@nixpkgs.nixlore.dev>
In-Reply-To: <296049@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#issuecomment-2093365461
X-GitHub-Login: Sleepful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not use buildComposerProject instead which involves less code gen?

@SuperSandro2000 No specific reason. I did not know of `buildComposerProject` at the time of this PR. I saw other projects using `node2nix` and it seemed like a very solid approach, instead of relying on the package versions in the nixpkgs. 

Additionally it took me a good amount of work to get this working with the current configuration. Do you consider that I should re-write the PR to use `buildComposerProject` instead? I would rather not, but I understand the issue of `diffs` that could become a risk due to difficulty to review. Looking forward to your thoughts.
