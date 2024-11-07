From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atuin
Date: Thu, 07 Nov 2024 10:59:01 +0000
Message-ID: <354134.c2461932665@nixpkgs.nixlore.dev>
In-Reply-To: <354134@nixpkgs.nixlore.dev>
References: <354134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354134#issuecomment-2461932665
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be related to / fixed by the new Apple SDK pattern? I noticed atuin breaking right after staging-next made its way to nixpkgs-unstable. Relevant tracking issue: #354146
