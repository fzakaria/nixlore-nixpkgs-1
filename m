From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Sun, 21 Jul 2024 08:46:44 +0000
Message-ID: <327592.c2241531306@nixpkgs.nixlore.dev>
In-Reply-To: <327592@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#issuecomment-2241531306
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird, even after setting `gradleBuildTask = "shadowJar";` it is still trying to run the `createExe` task 🤔. I can exclude that task explicitly but this shouldn't happen, right?
