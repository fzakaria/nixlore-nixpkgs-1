From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Mon, 14 Apr 2025 07:29:22 +0000
Message-ID: <390039.r2763362765@nixpkgs.nixlore.dev>
In-Reply-To: <390039@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#pullrequestreview-2763362765
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I understanding it correctly, that one test still is running since 4 days?

Yeah, it can take time for ofborg to pick up build jobs, depending on how much work there currently is.

That being said, I'm not sure, whether it will build anything here anyway, because the package is unfree. So the build will need to be confirmed via nixpkgs-review once the PR is ready.

> I just copied the major part of the file from the smartgit package.

My overall confidence in "we have not brought over any unneeded left-overs" is not very high, yet. It would be good to go through the parts where you might not be sure about whether they are needed or not and try again without them. If you find something that seems to be needed, but you don't know / can't explain why - then this should be mentioned and discussed.
