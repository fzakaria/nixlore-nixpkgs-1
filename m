From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Wed, 01 Nov 2023 18:19:13 +0000
Message-ID: <264716.c1789436602@nixpkgs.nixlore.dev>
In-Reply-To: <264716@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#issuecomment-1789436602
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here are some initial comments. I'm still a bit unsure about the `nativeBuildInputs`, so I hope some other reviewers that know more about scm python applications could have a closer look. Cool stuff!

I do not know much about scm python applications either, but if it helps, the reason I had pip and git as `nativeBuildInputs` was because unimatrix would not be built without an error otherwise. To my understanding, it required the pip python module and needed to run git to get version information.

Although after implementing your recommendations, I was able to remove pip, which I suspect may have something to do with using `python3Packages` instead of `python3.pkgs`.
