From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sat, 13 Apr 2024 00:37:54 +0000
Message-ID: <296461.r1998774656@nixpkgs.nixlore.dev>
In-Reply-To: <296461@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#pullrequestreview-1998774656
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made all the updates.


I've updated the default libsolv library tonow build with conda as a default. 
Regarding the language in the release notes: I don't have any preference. Both are fine with me. I've updated them with your suggestions. 
pythonImportChecks: There was one package (conda-libmamba-solver) that I could not add it as it would create a circular dependency. I left a comment about it.
