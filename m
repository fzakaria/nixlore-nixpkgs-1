From: "StoicDeveloper" <StoicDeveloper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module improvement: gitlab-runner settings for individual runners
Date: Fri, 20 Mar 2026 03:41:47 +0000
Message-ID: <326256.c4095244071@nixpkgs.nixlore.dev>
In-Reply-To: <326256@nixpkgs.nixlore.dev>
References: <326256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326256#issuecomment-4095244071
X-GitHub-Login: StoicDeveloper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a lot of runner settings that are currently unsupported. My current work would be simplified if the gitlab-runner service supported the `--docker-network-mode` registration arg. @gabyx @krav is there any intention to support more args, or to add an `additionalConfig` option as suggested by OP?
