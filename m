From: "SystematicError" <SystematicError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Studio not working in Vinegar?
Date: Sat, 20 Jan 2024 13:10:47 +0000
Message-ID: <282315.c1902090893@nixpkgs.nixlore.dev>
In-Reply-To: <282315@nixpkgs.nixlore.dev>
References: <282315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282315#issuecomment-1902090893
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this, and I believe [this](https://vinegarhq.org/Troubleshooting/index.html#your-gpu-is-incompatible-error) is the issue you are getting.

The Vinegar wiki states that you need the `childwindow` patch to fix this issue, however the problem is that all the upstream vinegar patches are on an older version of wine (except for the `segregrevert` patch which was rebased to 9.0rc2). Currently the Vinegar team is working on porting these patches to 9.0 stable.
