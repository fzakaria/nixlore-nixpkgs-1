From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Sun, 24 Nov 2024 14:53:46 +0000
Message-ID: <358116.c2496044744@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2496044744
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pitkling Yah, that's the part I have no explanation for. Also, it was building in Hydra until about 3-4 weeks ago, which makes me think that it must have been something else that changed that caused the new behavior. I considered opening up a PR with this change, but, as you say, it was made a static library for a reason and also I suspect this is just a symptom of a more complex behavior.
