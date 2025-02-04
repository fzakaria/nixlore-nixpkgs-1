From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: Fix upstream issue with shared memory backing file creation
Date: Tue, 04 Feb 2025 08:45:20 +0000
Message-ID: <378844.r2592100840@nixpkgs.nixlore.dev>
In-Reply-To: <378844@nixpkgs.nixlore.dev>
References: <378844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378844#pullrequestreview-2592100840
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

After fixing these issues, squash the commits to a single commit:
```
openmpi: Fix upstream issue with <continue here something concise>

See: https://github.com/open-mpi/ompi/issues/12784
```
The link used in the commit message will be observed from the issue description. Note also that I used the `openmpi` prefix, as that is the name of the Nixpkgs attribute, although upstream uses `open-mpi` as the project name. The reasoning for that should be somewhere in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md .
