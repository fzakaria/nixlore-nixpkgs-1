From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Wed, 14 May 2025 17:23:54 +0000
Message-ID: <371078.c2880994060@nixpkgs.nixlore.dev>
In-Reply-To: <371078@nixpkgs.nixlore.dev>
References: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-2880994060
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First problem I'm seeing here is that the update script can't disambiguate between different kinds of runs to pull the artifacts from - at time of writing, the script actually returns results for a pull request run! We probably need to loop through the several most recent runs and find the last one that was for the branch we want - beta for now, and then stable as soon as that release comes out.

Everything else looks good to my eyes; I'll do some more testing in the coming days and report back.
