From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Fri, 20 Sep 2024 20:28:33 +0000
Message-ID: <343204.c2364570327@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2364570327
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've checked that with the team, we can use the latest commit - for the python-bindings `cargo build --release` should be enough, for the rust library the build process should be sth. like this:
> 
> ```
> cd python-proton-vpn-local-agent 
> cargo build --release 
> mv target/release/libpython_proton_vpn_local_agent.so local_agent.so
> ```

Can you push a commit for this on the PR branch?
