From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: 1.1.2 -> 1.1.5
Date: Thu, 28 Mar 2024 09:08:39 +0000
Message-ID: <299692.c2024721501@nixpkgs.nixlore.dev>
In-Reply-To: <299692@nixpkgs.nixlore.dev>
References: <299692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299692#issuecomment-2024721501
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please somebody check this PR, I grep the entire repository and seems like `python3Packages.milc` is being used for solely `qmk` so I believe it's safe to update it to latest version (v1.8.0) instead of the `>v1.6.8` specified in the `qmk` deps requirements file.
