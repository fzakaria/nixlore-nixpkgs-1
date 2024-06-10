From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_bazel=5F7_7.1.2_=E2=86=92_7.3.x?=
Date: Mon, 10 Jun 2024 16:50:29 +0000
Message-ID: <318833.c2158859843@nixpkgs.nixlore.dev>
In-Reply-To: <318833@nixpkgs.nixlore.dev>
References: <318833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318833#issuecomment-2158859843
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hjkatz please see my [comment](https://github.com/NixOS/nixpkgs/pull/314279#issuecomment-2141353745) containing two ideas for solving this.
The `bazel vendor` command will only result in a usable vendor dir after 7.3. 
So in my eyes, you have the following options:

- implement a proxy as explained in my comment
- Create a manual list of dependencies as a json file that is committed in Nixpkgs
