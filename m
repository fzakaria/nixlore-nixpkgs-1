From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook: set cargo target linker via env
Date: Thu, 27 Mar 2025 04:25:46 +0000
Message-ID: <389204.c2756634856@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204#issuecomment-2756634856
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stephen-huan: do you know which environment variables from the `setEnv` cause the issue? They may not all be needed. 

For cross compiling some larger rust projects that use `cc-rs`, there are some important environment variables in there which tell `cc-rs` what compiler/linker to use. 

All of the variables should probably be grouped, and moved into hooks, but someone who knows what all the env variables do should probably do it
