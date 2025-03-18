From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langchain*: fix automatic updates
Date: Tue, 18 Mar 2025 20:38:14 +0000
Message-ID: <390196.c2734667183@nixpkgs.nixlore.dev>
In-Reply-To: <390196@nixpkgs.nixlore.dev>
References: <390196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390196#issuecomment-2734667183
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying explicitly supplying `versionRegex` to the update script per module. The last time I had a mass update script, it supplied this value so I'm not entirely sure it will work. 

If it fails, we need to look upstream to either the python updater or the generic update script (the latter seems *very* unlikely).
