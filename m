From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebangs` should error when unable to patch a shebang
Date: Fri, 01 Mar 2024 18:45:51 +0000
Message-ID: <289101.c1973739083@nixpkgs.nixlore.dev>
In-Reply-To: <289101@nixpkgs.nixlore.dev>
References: <289101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289101#issuecomment-1973739083
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may cause some side effects, for example, some scripts only used by project maintainers may cause the build to fail, while pulling in build-time dependencies that are not needed is not a good idea.
